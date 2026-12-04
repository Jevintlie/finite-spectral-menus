"""Export one v9 rank-one NPZ as exact rationals and build a Lean certificate.

Decimal estimates supply trial competitor directions. Lean checks the
inequalities over the real numbers for the actual rational directions.
"""
import argparse
import ast
from decimal import Decimal, localcontext
from fractions import Fraction as Q
import hashlib
import json
from math import prod
from pathlib import Path
import struct
import zipfile

ROOT = Path(__file__).resolve().parent
DATA = ROOT.parent / 'algorithmic_extension/results'
ZIP = DATA / 'confirmation_v1/mirror_K2_reused.npz'
DIGEST = '6d699c40099c64852af71ff514cc5b737b2a3cdf59878a17b267866fb55fe1aa'


def payload(z, name, shape):
    data = z.read(name+'.npy')
    if data[:8] != b'\x93NUMPY\x01\x00':
        raise ValueError(name)
    size = int.from_bytes(data[8:10], 'little')
    hdr = ast.literal_eval(data[10:10+size].decode('ascii'))
    if hdr['shape'] != shape or hdr['fortran_order'] is not False:
        raise ValueError(f'Unexpected NPY layout in {name}')
    descr = hdr['descr']
    width = {'<i8':8, '<i4':4, '<f8':8}[descr]
    raw = data[10+size:]
    if len(raw) != width*prod(shape):
        raise ValueError(f'Unexpected NPY payload length in {name}')
    return descr,raw


def array(z, name, shape):
    descr,raw = payload(z,name,shape)
    fmt = {'<i8': 'q', '<i4': 'i', '<f8': 'd'}[descr]
    return [Q(x) for x, in struct.iter_unpack('<'+fmt, raw)]


def lit(x):
    x = Q(x)
    return f'({x.numerator}/{x.denominator} : ℝ)'


def generate():
    if hashlib.sha256(ZIP.read_bytes()).hexdigest() != DIGEST:
        raise ValueError('Input differs from v9')
    with zipfile.ZipFile(ZIP) as z:
        A = array(z,'A',(2,2))
        flat = array(z,'C',(2,2,2))
        C = [flat[:4],flat[4:]]
        overhead = array(z,'d',(2,))
        bases = array(z,'bases',(2,2,1))
        segments = array(z,'segments',(2,2))
        assert array(z,'rank',()) == [1] and array(z,'upper',()) == [2]
    row, = [r for r in json.loads((DATA/'certificates_v2/summary.json').read_text())['rows']
            if r['artifact'] == ZIP.name]
    assert row['artifact_sha256'] == DIGEST
    wpts = list(map(Q,row['witness_points']))
    assert segments == [Q(v) for s in row['upper_segments'] for v in (s['left'],s['right'])]
    assert segments[0] == 0 and segments[1] == segments[2] and segments[3] == 2
    out = ['import Matrix2', '', 'namespace SpectralMenus.Mirror', 'open Matrix2',
           'noncomputable section', '', '-- v9 NPZ SHA-256 '+DIGEST]
    for name,mat in zip(['A','C0','C1'],[A,*C]):
        assert mat[1] == mat[2]
        out.append('def '+name+' : Sym := ⟨'+', '.join(lit(mat[k]) for k in (0,1,3))+'⟩')
    for name,v in [('d0',overhead[0]),('d1',overhead[1]),('U',Q(row['upper'])),
                   ('ell',Q(row['lower'])),('splitPrice',segments[1]),*[(f'x{i}',x) for i,x in enumerate(wpts)]]:
        out.append('def '+name+' : ℝ := '+lit(v))
    def ray(name,x,y):
        out.append(f'def {name} : Ray := ⟨{lit(x)}, {lit(y)}, by norm_num⟩')
    ray('u0',*bases[:2])
    ray('u1',*bases[2:])
    out.extend(['abbrev Preset := Ray × Bool',
                'def L (z : Preset) : Line := if z.2 then line A C1 d1 z.1 else line A C0 d0 z.1'])
    simp = 'A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1'
    for i,(segment,a,b) in enumerate(zip(row['upper_segments'],['0','splitPrice'],['splitPrice','2'])):
        j = segment['site']
        flag = ['false','true'][j]
        out.extend([f'def preset{i} : Preset := (u{i},{flag})',
                    f'theorem upper{i} (p : ℝ) (ha : {a} ≤ p) (hb : p ≤ {b}) : Covers L preset{i} p U := by',
                    '  apply covers_between ha hb',
                    '  all_goals', '    rintro ⟨v,flag⟩', '    cases flag',
                    f'    all_goals simp only [L,preset{i},Bool.false_eq_true,ite_false,ite_true]',
                    '    all_goals apply endpointUpper',f'    all_goals norm_num [{simp}]'])
    out.extend(['theorem upper_menu (p : ℝ) (h0 : 0 ≤ p) (h2 : p ≤ 2) :',
                '    Covers L preset0 p U ∨ Covers L preset1 p U := by',
                '  rcases le_total p splitPrice with h|h',
                '  · exact Or.inl (upper0 p h0 h)', '  · exact Or.inr (upper1 p h h2)'])
    def trial(p,j):
        h = [-a+p*c for a,c in zip(A,C[j])]
        dec = lambda x: Decimal(x.numerator)/Decimal(x.denominator)
        with localcontext() as ctx:
            ctx.prec = 60
            a,b,_,c = map(dec,h)
            eigen = (a+c-((a-c)**2+4*b*b).sqrt())/2
            x,y = h[1],Q(eigen-a).limit_denominator(10**12)
        return (h[0]*x*x+2*h[1]*x*y+h[3]*y*y)/(x*x+y*y)+p*overhead[j],j,x,y
    for i,p in enumerate(wpts):
        cost,j,x,y = min(trial(p,j) for j in range(2))
        ray(f'v{i}',x,y)
        out.append(f'def alt{i} : Preset := (v{i},'+['false','true'][j]+')')
        out.append(f'def cap{i} : ℝ := '+lit(cost))
        out.append(f'theorem cap{i}_value : (L alt{i}).eval x{i} = cap{i} := by norm_num [L,alt{i},v{i},cap{i},{simp}]')
    for i,pair in enumerate(row['pairs']):
        a,b=wpts[i:i+2]
        assert (a,b)==(Q(pair['left']),Q(pair['right'])) and len(pair['dual_prices'])==2
        out.extend([f'theorem exclude{i} (z : Preset) : ¬ (Covers L z x{i} ell ∧ Covers L z x{i+1} ell) := by',
                    '  rintro ⟨ha,hb⟩',f'  have l := ha alt{i}',f'  have r := hb alt{i+1}',
                    f'  rw [cap{i}_value] at l',f'  rw [cap{i+1}_value] at r',
                    '  obtain ⟨u,j⟩ := z','  cases j'])
        for j,q in enumerate(pair['dual_prices']):
            w=lit((Q(q)-a)/(b-a))
            out.extend([f'  · apply pair_block A C{j} d{j} x{i} x{i+1} {w} cap{i} cap{i+1} ell u',
                        f'    · constructor <;> norm_num',f'    · norm_num [cap{i},cap{i+1},{simp}]',
                        f'    · norm_num [cap{i},cap{i+1},{simp}]',f'    · exact ⟨l,r⟩'])
    out.extend(['def prices (i : Fin 3) := if i=0 then x0 else if i=1 then x1 else x2',
                'theorem lower_menu (M : Fin 2 → Preset) :',
                '    ∃ p ∈ Set.Icc (0:ℝ) 2, ∀ i, ¬ Covers L (M i) p ell := by',
                '  have ord : Monotone prices := by',
                '    intro i j h; fin_cases i <;> fin_cases j <;> norm_num [prices,x0,x1,x2,Fin.le_def] at *',
                '  have block (i : Fin 2) (z : Preset) :',
                '      ¬ (Covers L z (prices i.castSucc) ell ∧ Covers L z (prices i.succ) ell) := by',
                '    fin_cases i', '    · exact exclude0 z', '    · exact exclude1 z',
                '  obtain ⟨j,hj⟩ := lower_certificate L M prices ord ell block',
                '  refine ⟨prices j,?_,hj⟩',
                '  fin_cases j <;> norm_num [Set.mem_Icc,prices,x0,x1,x2]', '',
                'def cheapest (u : Ray) : Bool := decide (rq C1 u+d1 ≤ rq C0 u+d0)',
                'theorem cheapest_le (u : Ray) (j : Bool) {p : ℝ} (hp : 0 ≤ p) :',
                '    (L (u,cheapest u)).eval p ≤ (L (u,j)).eval p := by',
                '  by_cases h : rq C1 u+d1 ≤ rq C0 u+d0',
                '  · cases j <;> simp [cheapest,h,L,line,Line.eval]; exact mul_le_mul_of_nonneg_left h hp',
                '  · cases j <;> simp [cheapest,h,L,line,Line.eval]; exact mul_le_mul_of_nonneg_left (le_of_not_ge h) hp',
                'theorem lower_two_rays (M : Fin 2 → Ray) :',
                '    ∃ p ∈ Set.Icc (0:ℝ) 2, ∀ i, ∃ v : Ray,',
                '      (L (v,cheapest v)).eval p + ell < (L (M i,cheapest (M i))).eval p := by',
                '  obtain ⟨p,hp,bad⟩ := lower_menu (fun i => (M i,cheapest (M i)))',
                '  refine ⟨p,hp,fun i => ?_⟩',
                '  have ne := bad i; unfold Covers at ne; push_neg at ne',
                '  obtain ⟨⟨v,j⟩,h⟩ := ne',
                '  exact ⟨v,(add_le_add_right (cheapest_le v j hp.1) ell).trans_lt h⟩',
                'end', 'end SpectralMenus.Mirror', ''])
    return '\n'.join(out)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--check',action='store_true')
    args = p.parse_args()
    target = ROOT/'Mirror.lean'
    result = generate()
    if args.check:
        if target.read_text(encoding='utf8') != result:
            raise SystemExit('Mirror.lean differs from the matrix export')
    else:
        target.write_text(result,encoding='utf8')
