"""Derive certified polar-trace inputs from both archived grid presets."""
import argparse
import zipfile
from export_grid import ARCHIVE, N, W, ROOT, array, inputs, table


def generate():
    base, _, mats = inputs()
    rank = 2
    with zipfile.ZipFile(ARCHIVE) as z:
        data = array(z, 'bases', (2,N,rank))
    lines = ['import GridData','import PackedTrace','','namespace SpectralMenus.GridBases',
             'open PackedTrace PivotBox GridData','set_option maxHeartbeats 0',
             'set_option maxRecDepth 12000','']
    names = ['task','cost0','cost1']
    norms = []
    for name,mat in zip(names,mats):
        norm=max(sum(abs(mat[max(i,j)][abs(i-j)]) for j in range(max(0,i-W),min(N,i+W+1))) for i in range(N))
        norms.append(norm)
        lines += [f'def {name}Bound : Int := {norm}',
                  f'theorem {name}_rows (i : Nat) (hi : i<{N}) : rowNorm {N} {W} {name} i≤{name}Bound := by',
                  f'  let test (j : Nat) := decide (rowNorm {N} {W} {name} j≤{name}Bound)',
                  '  have checked : testBlock test 0 7=true := by decide',
                  '  exact of_decide_eq_true (block_sound test 0 7 checked i (Nat.zero_le _) hi)','']
    for idx in range(2):
        vals=data[idx*N*rank:(idx+1)*N*rank]
        s=max(x.denominator for x in vals)
        if any((v*s).denominator!=1 for v in vals):
            raise ValueError('Inexact dyadic grid basis conversion')
        integers=[int(v*s) for v in vals]
        u=[integers[i*rank:(i+1)*rank] for i in range(N)]
        defect=max(sum(abs(sum(v[j]*v[k] for v in u)-(s*s if j==k else 0)) for k in range(rank))
                   for j in range(rank))
        name=f'u{idx}'
        table(lines,name+'Data','Int',[f'({x})' for x in integers])
        lines += [f'def {name} (i k : Nat) := {name}Data (i*{rank}+k)',
                  f'def {name}Scale : Int := {s}',f'def {name}Err : Int := {defect}',
                  f'theorem {name}_defects (j : Nat) (hj : j<{rank}) : defect {N} {rank} {name} {name}Scale j≤{name}Err := by',
                  f'  interval_cases j <;> decide','']
        results,proofs=[],[]
        for matrix,mat,norm in zip(names,mats,norms):
            form=sum(u[i][k]*mat[max(i,j)][abs(i-j)]*u[j][k] for i in range(N)
                     for j in range(max(0,i-W),min(N,i+W+1)) for k in range(rank))
            key=name+matrix
            lines += [f'theorem {key}_sum : center {N} {W} {rank} {matrix} {name}=({form}) := by decide',
                      f'noncomputable def {key}Value : ℝ := (({form}:Int):ℝ)/(({name}Scale:ℝ)^2*base)',
                      f'noncomputable def {key}Error : ℝ := ({rank}:ℝ)*(({matrix}Bound:ℝ)/base)*(({name}Err:ℝ)/({name}Scale:ℝ)^2)']
            results.append(f'|(PackedBand.matrix {N} {W} {matrix} base*P.val).trace-{key}Value|≤{key}Error')
            proofs += [f'  · have h := estimate {W} {matrix} base {matrix}Bound (by decide) {matrix}_rows',
                       f'    simpa only [{key}_sum,{key}Value,{key}Error] using h']
        lines += [f'theorem {name}_projector : ∃ P : SpectralFamily.grass (Fin {N}) {rank},',
                  f'    P.val*basis {N} {rank} {name} {name}Scale=basis {N} {rank} {name} {name}Scale ∧',
                  '    '+' ∧\n    '.join(results)+' := by',
                  f'  obtain ⟨P,fix,estimate⟩ := actual_preset {name} (by decide : {name}Scale≠0)',
                  f'    (by decide : {name}Err<{name}Scale^2) {name}_defects',
                  '  refine ⟨P,fix,?_,?_,?_⟩',*proofs,'']
    return '\n'.join([*lines,'end SpectralMenus.GridBases',''])


if __name__ == '__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    path=ROOT/'GridBases.lean'
    source=generate()
    if args.check:
        if path.read_text(encoding='utf8')!=source:
            raise SystemExit('GridBases.lean differs from the archived grid menu')
    else:
        path.write_text(source,encoding='utf8')
