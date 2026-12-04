"""Bind both saved bases to exact projector traces on all three raw matrices."""
from fractions import Fraction
import argparse
import hashlib
import zipfile
from export_path import ARCHIVE, ROOT, SHA, array, bands, emit_table


def generate(archive=ARCHIVE, digest=SHA, namespace='PathBases', depth=10, matrix_module='PathRecord'):
    n = 2**depth
    if hashlib.sha256(archive.read_bytes()).hexdigest() != digest:
        raise ValueError('Unexpected path archive digest')
    with zipfile.ZipFile(archive) as z:
        planes = array(z, 'bases', (2, n, 2))
        mats = [bands(z, n, i) for i in range(3)]
    scale = max(x.denominator for mat in mats for row in mat for x in row)
    lines = ['import DyadicTrace', 'import '+matrix_module, '',
             f'namespace SpectralMenus.{namespace}', 'open PivotBox SturmCheck DyadicTrace '+matrix_module,
             'set_option maxRecDepth 12000', 'set_option maxHeartbeats 0', '',
             '-- Binary64 archived inputs, source NPZ SHA-256 '+digest]
    for index in range(2):
        name = f'u{index}'
        plane = planes[index*2*n:(index+1)*2*n]
        s = max(x.denominator for x in plane)
        scaled = [x*s for x in plane]
        if any(x.denominator != 1 for x in scaled):
            raise ValueError('Inexact basis conversion')
        u = list(zip(map(int, scaled[::2]), map(int, scaled[1::2])))
        emit_table(lines, name+'Rows', 'Row', [f'({x},{y})' for x,y in u])
        lines += [f'def {name} (i : Nat) (k : Fin 2) : Int := if k=0 then ({name}Rows i).1 else ({name}Rows i).2',
                  f'def {name}Scale : Int := {s}']
        gram = {(j,k): sum(v[j]*v[k] for v in u) for j,k in [(0,0),(0,1),(1,1)]}
        for (j,k),value in gram.items():
            lines.append(f'theorem {name}G{j}{k} : gramSum {depth} {name} {j} {k}=({value}) := by decide')
        g,h,k = gram[0,0],gram[0,1],gram[1,1]
        det = g*k-h*h
        if det <= 0:
            raise ValueError('Rank deficient basis')
        conclusions, proofs = [], []
        for matrix, mat in zip(['task','cost0','cost1'], mats):
            entries = []
            for j,t in [(0,0),(0,1),(1,0),(1,1)]:
                value = sum(scale*(a*v[j]*v[t]+b*(v[j]*prev[t]+v[t]*prev[j]))
                            for (a,b),v,prev in zip(mat,u,[(0,0),*u[:-1]],strict=True))
                if value.denominator != 1:
                    raise ValueError('Inexact compressed entry')
                value = int(value)
                entries.append(value)
                lines.append(f'theorem {name}{matrix}{j}{t} : entrySum {depth} {matrix} {name} {j} {t}=({value}) := by decide')
            numerator = k*entries[0]-h*entries[1]-h*entries[2]+g*entries[3]
            denominator = det*scale
            value = Fraction(numerator,denominator)
            # Retain the unreduced quotient for proof by integer evaluation.
            lines.append(f'noncomputable def {name}{matrix}Value : ℝ := (({numerator}:Int):ℝ)/(({denominator}:Int):ℝ)')
            lines.append(f'-- Reduced exact value: {value}')
            conclusions.append(f'((matrix (fun i : Fin {n} => {matrix} i.val) base)*P.val).trace={name}{matrix}Value')
            refs = ','.join(f'{name}{matrix}{j}{t}' for j,t in [(0,0),(0,1),(1,0),(1,1)])
            proofs.append(f'  · exact (obj {matrix} base (by decide)).trans (by rw [{refs}]; rfl)')
        lines += [f'theorem {name}_projector : ∃ P : SpectralFamily.grass (Fin {n}) 2,',
                  f'    P.val*basis {depth} {name} {name}Scale=basis {depth} {name} {name}Scale ∧',
                  '    '+' ∧\n    '.join(conclusions)+' := by',
                  f'  obtain ⟨P,fix,obj⟩ := rank_two_trace {depth} {name} {name}Scale (by decide) _ _ _',
                  f'    {name}G00 {name}G01 {name}G11 (by decide)',
                  '  refine ⟨P,fix,?_,?_,?_⟩', *proofs, '']
    return '\n'.join([*lines, f'end SpectralMenus.{namespace}',''])


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    source = generate()
    path = ROOT / 'PathBases.lean'
    if args.check:
        if path.read_text(encoding='utf8') != source:
            raise SystemExit('PathBases.lean differs from the archived bases')
    else:
        path.write_text(source, encoding='utf8')
