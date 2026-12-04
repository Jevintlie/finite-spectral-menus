"""Certify a complete working dense-verifier execution on a frozen menu."""
import argparse
from contextlib import ExitStack
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from unittest.mock import patch

import numpy as np

from check_dense_broadcast import frame_trace, iv, lean_words, scalar_box, scalar_word
from export_mirror import ROOT, DATA
from export_recorded import GROUPS
from replay_dense import lake_environment, replay_sources

FOLDERS = {'certificates_v2': 'confirmation_v1', 'warm_certificates_v1': 'warm_confirmation_v1',
           'dictionary_certificates_v1': 'dictionary_comparison_v2'}


def vector(items):
    return '![' + ','.join(items) + ']'


def frozen(group, name):
    index = 0
    for collection in GROUPS:
        rows = json.loads((DATA/collection/'summary.json').read_text())['rows']
        if collection == group:
            (i, record), = ((i, row) for i, row in enumerate(rows) if row['artifact'] == name)
            path = DATA/FOLDERS[group]/name
            if hashlib.sha256(path.read_bytes()).hexdigest() != record['artifact_sha256']:
                raise ValueError('Dense execution input digest mismatch')
            return path, record, index + i
        index += len(rows)
    raise ValueError('Unknown certificate collection')


def emit_words(lines, name, matrix):
    width = matrix.shape[1]
    lines += [f'def {name}Data : Array Nat := {lean_words(matrix)}',
              f'def {name} (i j : Nat) := {name}Data[i*{width}+j]!']


def assemble(n, r, sites, branches, presets, bases, segments, witnesses, pairs):
    # Prove each expensive call once. A direct "by decide" for the whole menu
    # replays the same eigendecompositions at every reference to a shared price.
    claims = {}
    for (p, s), (tag, _) in branches.items():
        claims[tag] = f'{tag}.call.valid {n-1} {r} model {s} {p}=true'
    for (_, _, s), (tag, _) in presets.items():
        claims[tag] = (f'DensePresetAudit.accepts {n} {r} model.task (model.cost {s}) '
                       f'{tag}.presetBasis {tag}.savedFrame {tag}.savedReturn=true')
    frame_tags = []
    for basis, (left, _) in zip(bases, segments, strict=True):
        tag = presets[basis.tobytes(), scalar_word(left), 0][0]
        frame_tags.append(tag+'Frame')
        claims[tag+'Frame'] = f'DensePresetAudit.acceptsFrame {n} {r} {tag}.presetBasis {tag}.savedFrame=true'
    def site(p, s):
        return branches[scalar_word(p), s][0]
    lines = ['theorem assemble']
    lines.extend(f'    (h{tag} : {statement})' for tag, statement in claims.items())
    lines += ['    : accepted=true := by', '  simp only [accepted,DenseMenuAudit.accepts,decide_eq_true_eq]',
              '  refine ⟨by decide,by decide,?_,?_,?_,by decide,by decide⟩',
              '  · intro i', '    fin_cases i']
    for basis, segment, frame in zip(bases, segments, frame_tags, strict=True):
        lines.append(f'    · refine ⟨h{frame},?_,?_⟩')
        for p in segment:
            lines += ['      · simp only [Endpoint.valid,decide_eq_true_eq]', '        intro s', '        fin_cases s']
            for s in range(sites):
                tag = presets[basis.tobytes(), scalar_word(p), s][0]
                lines.append(f'        · exact ⟨h{site(p,s)},by decide,by decide,h{tag},by decide⟩')
    lines += ['  · intro j', '    fin_cases j']
    for p in witnesses:
        lines += ['    · intro s', '      fin_cases s']
        lines.extend(f'      · exact h{site(p,s)}' for s in range(sites))
    lines += ['  · intro i', '    fin_cases i']
    for pair in pairs:
        lines += ['    · simp only [WitnessPair.valid,decide_eq_true_eq]', '      intro s', '      fin_cases s']
        for s, p in enumerate(pair['dual_prices']):
            lines.append(f'      · exact ⟨by decide,by decide,h{site(p,s)},by decide⟩')
    return '\n'.join(lines), claims


def source(group, name):
    path, row, layout_index = frozen(group, name)
    with np.load(path) as archive:
        verifier = iv.IntervalVerifier(archive['A'], archive['C'], archive['d'],
                                       int(archive['rank']), float(archive['upper']))
        bases, segments = archive['bases'], archive['segments']
    n, r = verifier.n, verifier.rank
    count, budget = len(verifier.d), len(bases)
    ordinary = iv.IntervalVerifier(verifier.a, verifier.c, verifier.d, r, verifier.upper)
    ordinary_upper = ordinary.menu_upper(bases, segments)
    if list(map(list, segments)) != [[s['left'], s['right']] for s in row['upper_segments']]:
        raise ValueError('Archive segment prices differ from the recorded layout')
    lines = ['import DenseMenuAudit', 'import WordLayouts', 'open SpectralMenus Binary64 SoftwareInterval',
             'open VerifierMatrices DenseMenuAudit ArchiveModel WordCertificate','namespace WorkingDenseMenu',
             'set_option maxRecDepth 65536','set_option maxHeartbeats 0','set_option exponentiation.threshold 4096',
             'def boxes (n : Nat) (lo hi : Array Nat) : Array2 := fun i j => ⟨lo[i*n+j]!,hi[i*n+j]!⟩']
    emit_words(lines, 'task', verifier.a)
    for s, matrix in enumerate(verifier.c):
        emit_words(lines, f'cost{s}', matrix)
    costs = vector(f'cost{s}' for s in range(count))
    overheads = vector(str(scalar_word(x)) for x in verifier.d)
    lines.append(f'def model : Model {count} := ⟨task, {costs}, {overheads}⟩')

    # The actual menu methods call these wrappers. Serialize every distinct
    # branch and basis evaluation once, returning its original Python result.
    branches, presets = {}, {}
    def record(table, key, basis, price, site, method):
        if key not in table:
            tag = f'Call{method}{len(table)}'
            lines.append(f'namespace {tag}')
            result = frame_trace(lines, [], verifier, basis, price, method, site, prove_call=False)
            if method == 'site':
                lines.append('def call : SiteCall := ⟨siteBasis,siteEigen,siteReturn⟩')
            lines.append(f'end {tag}')
            table[key] = tag, result
        return table[key][1]

    def branch(price, site):
        return record(branches, (scalar_word(price), site), None, price, site, 'site')

    def objective(basis, price, site):
        return record(presets, (basis.tobytes(), scalar_word(price), site), basis, price, site, 'preset')

    def adaptive(price):
        return vector(branches[scalar_word(price), s][0]+'.call' for s in range(count))

    witnesses = row['witness_points']
    pairs = []
    lower_words = []
    with ExitStack() as stack:
        stack.enter_context(patch.object(verifier, 'branch', branch))
        stack.enter_context(patch.object(verifier, 'objective', objective))
        # Keep the actual endpoint subtractions, including the discarded low
        # endpoints. Before Python 3.12 the list comprehension has its own frame.
        endpoint_boxes = []
        subtract = iv.sub
        def observe_endpoint(a, b):
            result = subtract(a, b)
            caller = sys._getframe(1)
            if caller.f_code.co_name == '<listcomp>':
                caller = caller.f_back
            if caller.f_code is iv.IntervalVerifier.menu_upper.__code__:
                endpoint_boxes.append(result)
            return result
        with patch.object(iv, 'sub', observe_endpoint):
            observed = verifier.menu_upper(bases, segments)
        if observed != ordinary_upper:
            raise ValueError('Tracing changed the returned menu bounds or site selections')
        if len(endpoint_boxes) != budget * count * 2:
            raise ValueError('Incomplete live endpoint subtractions')
        if observed['upper'] > row['upper']:
            raise ValueError('Menu exceeds the archived upper endpoint')
        for i, pair in enumerate(row['pairs']):
            start, finish = witnesses[i:i+2]
            if [start, finish] != [pair['left'], pair['right']]:
                raise ValueError('Witness prices disagree')
            # pair_lower computes several subtractions per site. Its last
            # direct subtraction at each site is the returned chord residual.
            differences = {}
            subtract = iv.sub
            def observe_sub(a, b):
                value = subtract(a, b)
                caller = sys._getframe(1)
                if caller.f_code is iv.IntervalVerifier.pair_lower.__code__:
                    differences[caller.f_locals['site']] = value
                return value
            prices = pair['dual_prices']
            with patch.object(iv, 'sub', observe_sub):
                result = verifier.pair_lower(start, finish, prices)
            if result != ordinary.pair_lower(start, finish, prices):
                raise ValueError('Tracing changed a returned witness-pair bound')
            lower_words.append(str(scalar_word(result['lower'])))
            values = [differences[s] for s in range(count)]
            if result['lower'] <= row['lower'] or [float(v[0]) for v in values] != result['site_lower_bounds']:
                raise ValueError('Live witness-pair bounds disagree')
            dual = vector(str(scalar_word(p)) for p in prices)
            calls = vector(branches[scalar_word(p), s][0]+'.call' for s, p in enumerate(prices))
            pairs.append(f'⟨{dual},{calls},{vector(map(scalar_box, values))}⟩')
        endpoints = [[], []]
        frames = []
        directions = []
        for i, (basis, segment) in enumerate(zip(bases, segments, strict=True)):
            for side, p in enumerate(segment):
                calls = [presets[basis.tobytes(), scalar_word(p), s] for s in range(count)]
                if side == 0:
                    directions.append(calls[0][0]+'.presetBasis')
                    frames.append(calls[0][0]+'.savedFrame')
                diffs = vector(scalar_box(endpoint_boxes[(i*count+s)*2+side]) for s in range(count))
                saved = vector(tag+'.savedReturn' for tag, _ in calls)
                endpoints[side].append(f'⟨{adaptive(p)},{saved},{diffs}⟩')
    lines += [f'def menu : Menu {budget} {count-1} := {{',
              f'  basis := {vector(directions)}, frame := {vector(frames)},',
              f'  left := {vector(endpoints[0])}, right := {vector(endpoints[1])},',
              f'  witness := {vector(adaptive(p) for p in witnesses)}, pair := {vector(pairs)} }}',
              f'abbrev layout := WordLayouts.q{layout_index}',
              f'def accepted := DenseMenuAudit.accepts (by decide) {n-1} {r} model layout menu',
              f'def reportedLower : Fin {budget} → Nat := {vector(lower_words)}',
              f'def reportedUpper : Nat := {scalar_word(observed["upper"])}',
              'def returnedExactly := decide (finiteWord reportedUpper=true ∧',
              f'  menuUpperIndex (K:={budget}) (S:={count}) (by decide) (by decide)',
              '    (fun i s => ((menu.left i).difference s).hi) (fun i s => ((menu.right i).difference s).hi)',
              '    = index reportedUpper ∧ ∀ i, finiteWord (reportedLower i)=true ∧',
              f'    pairLowerIndex (S:={count}) (by decide) (fun s => ((menu.pair i).result s).lo) = index (reportedLower i))',
              ]
    assembly, proofs = assemble(n, r, count, branches, presets, bases, segments, witnesses, row['pairs'])
    lines.append('end WorkingDenseMenu')
    return '\n'.join(lines)+'\n', assembly, proofs, n, r, budget


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('group', choices=sorted(FOLDERS))
    parser.add_argument('archive')
    parser.add_argument('--screen', action='store_true', help='evaluate the checker without kernel replay')
    parser.add_argument('--cache-dir', type=Path, help='retain checked modules across interruptions')
    args = parser.parse_args()
    text, assembly, claims, n, r, budget = source(args.group, args.archive)
    subprocess.run(['lake','build','DenseMenuAudit','WordLayouts'],cwd=ROOT,check=True)
    with tempfile.TemporaryDirectory() as folder:
        path = Path(folder)/'Execution.lean'
        screen = f"""
open WorkingDenseMenu in
def main : IO Unit := do
  unless accepted do throw (IO.userError "trace rejected")
  unless returnedExactly do throw (IO.userError "returned endpoints differ")
  let invalid := {{ layout with lo := layout.hi }}
  if DenseMenuAudit.accepts (by decide) {n-1} {r} model invalid menu then
    throw (IO.userError "accepted impossible strict lower bound")
"""
        path.write_text(text+screen,encoding='utf8')
        lean = ['lake','env','lean','-s','65536','-j','1']
        subprocess.run([*lean,'--run',str(path)],cwd=ROOT,check=True)
        print('Executable check and impossible-bound control passed:', args.archive, flush=True)
        if args.screen:
            return
    header = """open SpectralMenus Binary64 SoftwareInterval VerifierMatrices DenseMenuAudit ArchiveModel WordCertificate
namespace WorkingDenseMenu
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 4096
"""
    modules = [('ExecutionTrace', text)]
    for tag, statement in claims.items():
        modules.append(('Execution'+tag, 'import ExecutionTrace\n'+header+
                        f'theorem ok{tag} : {statement} := by decide\nend WorkingDenseMenu\n'))
    imports = '\n'.join('import '+module for module, _ in modules)
    checked = 'theorem checked : accepted=true := assemble '+' '.join('ok'+tag for tag in claims)
    proof = f"""
{assembly}
{checked}
theorem returns_checked : returnedExactly=true := by decide
local instance : Nonempty (Preset ({n-1}+1) {r}) :=
  DenseMenuAudit.hasPreset (d:={n-1}) (r:={r}) (by decide) model layout menu checked
theorem minimax :
    value layout.lo < Greedy.optimum (family (r:={r}) (model.data ({n-1}+1))) (value layout.stop) {budget} ∧
    Greedy.optimum (family (r:={r}) (model.data ({n-1}+1))) (value layout.stop) {budget} ≤ value layout.hi :=
  DenseMenuAudit.sound (by decide) (by decide) model layout menu checked
end WorkingDenseMenu
"""
    modules.append(('ExecutionMinimax', imports+'\n'+header+proof))
    _, row, _ = frozen(args.group, args.archive)
    report = replay_sources(modules, row, lake_environment(),
                            ['#check WorkingDenseMenu.minimax', '#check WorkingDenseMenu.returns_checked'],
                            cache_dir=args.cache_dir, project_imports={'DenseMenuAudit', 'WordLayouts'})
    print(json.dumps(report), flush=True)


if __name__ == '__main__':
    main()
