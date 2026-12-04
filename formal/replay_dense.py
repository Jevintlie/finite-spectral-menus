"""Replay multisite dense minimax proofs, keeping one case's compiled files at a time."""
import argparse
from decimal import localcontext
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

from export_dense_multi import generate
from export_mirror import DATA, ROOT
from export_dense_ray import real
from verify import audit_modules


def archives():
    groups = [('certificates_v2', 'confirmation_v1'),
              ('warm_certificates_v1', 'warm_confirmation_v1'),
              ('dictionary_certificates_v1', 'dictionary_comparison_v2')]
    for group, folder in groups:
        rows = json.loads((DATA / group / 'summary.json').read_text())['rows']
        for row in rows:
            name = row['artifact']
            match = re.fullmatch(r'n(\d+)_r(\d+)_s(\d+)_seed(\d+)_K(\d+)_reused\.npz', name)
            if match and int(match[3]) > 1:
                yield (*map(int, match.groups()), folder, group), row


def lake_environment():
    cmd = [sys.executable, '-c', 'import os,json; print(json.dumps(dict(os.environ)))']
    return json.loads(subprocess.check_output(['lake', 'env', *cmd], cwd=ROOT, encoding='utf8'))


def archive_assertions(stem, budget, row):
    return [
        f'open SpectralMenus.{stem}Menu in',
        f'example : {real(row["lower"])} < SpectralMenus.Greedy.optimum model 2 {budget} ∧ '
        f'SpectralMenus.Greedy.optimum model 2 {budget} ≤ {real(row["upper"])} := by',
        '  simpa only [duration, lower, upper, div_one] using minimax',
    ]


def replay(case, row, environment):
    n, rank, sites, seed, budget, _, _ = case
    stem = f'Dense{n}R{rank}S{sites}Seed{seed}K{budget}'
    with localcontext() as context:
        context.prec = 80
        return replay_sources(generate(case), row, environment, archive_assertions(stem, budget, row))


def verify_dense_receipts(records):
    """Bind every additional multisite receipt to its NPZ and generated source text."""
    from export_dense_multi import cases
    defaults=set(cases())
    inventory={row['artifact']:(case,row) for case,row in archives() if case not in defaults}
    names=[rec['archive'] for rec in records]
    if len(names)!=len(set(names)) or set(names)!=set(inventory):
        raise ValueError('Dense receipt inventory differs from the streaming archive inventory')
    with localcontext() as context:
        context.prec=80
        for rec in records:
            case,row=inventory[rec['archive']]
            if (rec['archive_sha256']!=row['artifact_sha256']
                    or sorted(rec['axioms'])!=sorted(['propext','Quot.sound','Classical.choice'])):
                raise ValueError('Dense receipt failed the archive or axiom check: '+rec['archive'])
            source_hash=hashlib.sha256()
            count=0
            for module,source in generate(case):
                source_hash.update(module.encode()+b'\0'+hashlib.sha256(source.encode()).digest())
                count+=1
            if source_hash.hexdigest()!=rec['proof_sources_sha256'] or count!=rec['modules']:
                raise ValueError('Regenerated dense sources differ from their audit: '+rec['archive'])
            print('Validated dense receipt',rec['archive'],flush=True)


def file_hash(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream,'sha256').digest()


def cache_baseline(environment,entries,project_imports):
    """Bind compiled checkpoints to the elaborator and its imported libraries."""
    key=hashlib.sha256(b'spectral-checkpoint-v1')
    lean=Path(shutil.which('lean',path=environment['PATH'])).resolve()
    for binary in [lean,*sorted(lean.parent.glob('libleanshared*.dll'))]:
        key.update(file_hash(binary))
    key.update(subprocess.check_output([str(lean),'--version'],env=environment))
    local=(ROOT/'.lake/build/lib/lean').resolve()
    for entry in map(Path,entries):
        if entry==local:
            # Local proof imports use module names at the root of formal/.
            # Visit their closure, so an unrelated proof under development
            # does not invalidate days of checked grid products.
            pending=list(project_imports)
            seen=set()
            while pending:
                module=pending.pop()
                if module in seen or not (ROOT/(module+'.lean')).exists():
                    continue
                seen.add(module)
                for line in (ROOT/(module+'.lean')).read_text(encoding='utf8').splitlines():
                    if line.startswith('import '):
                        pending.extend(line.split()[1:])
            files=[entry/(module+'.olean') for module in sorted(seen)]
        else:
            files=sorted(entry.rglob('*.olean'))
        for path in files:
            key.update(str(path.resolve()).encode()+b'\0'+file_hash(path))
    return key


def replay_sources(sources, row, environment, assertions, *, cache_dir=None, project_imports=()):
    digest = hashlib.sha256()
    modules = []
    with tempfile.TemporaryDirectory(prefix='spectral-lean-') as name:
        directory = Path(name)
        env = dict(environment)
        entries = [str((ROOT / p).resolve()) for p in env['LEAN_PATH'].split(os.pathsep) if p]
        env['LEAN_PATH'] = os.pathsep.join([name, *entries])
        if cache_dir is not None:
            cache_dir.mkdir(exist_ok=True,parents=True)
            key=cache_baseline(environment,entries,project_imports)
            baseline=key.digest()
            dependency_keys={}
            print('Validated checkpoint toolchain and libraries',flush=True)
        for module, source in sources:
            path = directory / (module + '.lean')
            data = source.encode('utf8')
            path.write_bytes(data)
            digest.update(module.encode() + b'\0' + hashlib.sha256(data).digest())
            compiled=directory/(module+'.olean')
            reuse=False
            if cache_dir is not None:
                imports={s for line in source.splitlines() if line.startswith('import ') for s in line.split()[1:]}
                external=imports-dependency_keys.keys()
                if not external.issubset(project_imports):
                    raise ValueError('Untracked checkpoint imports: '+str(external-set(project_imports)))
                identity=module.encode()+b'\0'+hashlib.sha256(data).digest()
                key.update(identity)
                legacy=cache_dir/(key.hexdigest()+'.olean')
                closure=hashlib.sha256(b'proof-dependencies-v2\0'+baseline+identity)
                for imported in sorted(imports-external):
                    closure.update(dependency_keys[imported])
                dependency_keys[module]=closure.digest()
                dest=cache_dir/(closure.hexdigest()+'.olean')
                receipt=dest.with_suffix('.sha256')
                for candidate in (dest,legacy):
                    stamp=candidate.with_suffix('.sha256')
                    if candidate.exists() and stamp.exists():
                        shutil.copyfile(candidate,compiled)
                        reuse=file_hash(compiled).hex()==stamp.read_text()
                        if reuse:
                            break
            print('Reusing' if reuse else 'Checking', module, flush=True)
            if not reuse:
                subprocess.run(['lean', '-s', '65536', '-j', '1', '-o', module + '.olean', path.name],
                               cwd=directory, env=env, check=True)
                if cache_dir is not None:
                    with tempfile.NamedTemporaryFile(dir=cache_dir,delete=False) as stream, compiled.open('rb') as src:
                        shutil.copyfileobj(src,stream)
                    Path(stream.name).replace(dest)
                    with tempfile.NamedTemporaryFile(dir=cache_dir,mode='w',delete=False) as stamp:
                        stamp.write(file_hash(compiled).hex())
                    Path(stamp.name).replace(receipt)
            modules.append(module)
        # Check the conclusion with the original bounds and budget independently of
        # the generated menu module's names for those constants.
        report = audit_modules(modules, directory=directory, environment=env, assertions=assertions)
    return dict(archive=row['artifact'], archive_sha256=row['artifact_sha256'],
                proof_sources_sha256=digest.hexdigest(), **report)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--dimension', type=int, choices=[16, 32, 64])
    parser.add_argument('--archive', help='exact archived NPZ filename')
    parser.add_argument('--report-dir', type=Path, help='save one JSON result after each successful audit')
    args = parser.parse_args()
    selected = [(case, row) for case, row in archives()
                if args.dimension in (None, case[0]) and args.archive in (None, row['artifact'])]
    if not selected or len({row['artifact'] for _, row in selected}) != len(selected):
        raise ValueError('Empty or ambiguous collection of archives')
    subprocess.run(['lake', 'build', 'MultiCertificate', 'PackedProducts'], cwd=ROOT, check=True)
    environment = lake_environment()
    for case, row in sorted(selected, key=lambda item: (item[0][0], item[0][4], item[0][3], item[0][1])):
        result = replay(case, row, environment)
        print(json.dumps(result), flush=True)
        if args.report_dir:
            args.report_dir.mkdir(parents=True, exist_ok=True)
            path = args.report_dir / (row['artifact'] + '.json')
            with tempfile.NamedTemporaryFile(mode='w', encoding='utf8', dir=args.report_dir,
                                             delete=False) as stream:
                json.dump(result, stream, indent=2)
                stream.write('\n')
            Path(stream.name).replace(path)


if __name__ == '__main__':
    main()
