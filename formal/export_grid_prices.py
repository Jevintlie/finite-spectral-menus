"""One-sided counts sufficient for the other prices of the saved grid certificate."""
import argparse
from fractions import Fraction
import json
import zipfile
from export_grid import ARCHIVE, DATA, N, W, ROOT, SHA, array, inputs, count_file

# Proposals from an ordinary eigensolver, in units of 2^-40. The exported
# strict-count proofs check each one against the original band entries.
REQUESTS = [
    ('Zero',0,'Lo',(-3100581215843,-3069501146281)),
    ('Zero',0,'Hi',(-3100581215843,-3069501146281)),
    ('End',0,'Lo',(-1691817649372,-1278316132992)),
    ('End',1,'Lo',(-1408430821196,-1320811129090)),
    ('W',1,'Hi',(-2377127354199,-2289519478308)),
    ('V',0,'Hi',(-1691854192475,-1278375490039)),
    ('D00',0,'Lo',(-2586966977821,-2565178474402)),
    ('D01',1,'Lo',(-2766927032517,-2687685852770)),
    ('D10',0,'Lo',(-2209436945372,-1987756804232)),
    ('D11',1,'Lo',(-1867246850972,-1753388217435)),
]


def real(x):
    return f'(({x.numerator}:ℝ)/{x.denominator})'


def certificate():
    record, = (x for x in json.loads((DATA/'banded_certificates_v2'/'summary.json').read_text())['rows']
               if x['artifact_sha256']==SHA)
    with zipfile.ZipFile(ARCHIVE) as z:
        overhead = array(z,'d',(2,))
        B, = array(z,'upper',())
        seg = array(z,'segments',(2,2))
    pts=list(map(Fraction,record['witness_points']))
    if pts[0]!=0 or seg!=[0,seg[1],seg[1],B] or not 0<pts[1]<pts[2]<=B:
        raise ValueError('Unexpected witness or partition')
    prices={'Zero':pts[0],'End':B,'W':pts[1],'V':pts[2],'Split':seg[1]}
    for j,pair in enumerate(record['pairs']):
        if [Fraction(pair[k]) for k in ('left','right')]!=pts[j:j+2]:
            raise ValueError('Unexpected witness pair')
        for s,v in enumerate(pair['dual_prices']):
            prices[f'D{j}{s}']=Fraction(v)
    return record,prices,overhead


def header(prices,overhead):
    lines=['import GridData','import ArchiveModel','','namespace SpectralMenus.GridRates',
           'open PackedBand GridData','']
    lines += [f'noncomputable def p{key} : ℝ := {real(x)}' for key,x in prices.items()]
    lines += [f'noncomputable def M : ArchiveModel.Data {N} Bool where',
              f'  task := matrix {N} {W} task base',
              f'  cost := fun s => if s then matrix {N} {W} cost1 base else matrix {N} {W} cost0 base',
              f'  overhead := fun s => if s then {real(overhead[1])} else {real(overhead[0])}']
    for site in [0,1]:
        lines += [f'theorem sym{site} (p : ℝ) : (Pencils.pencil M.task (M.cost {str(bool(site)).lower()}) p).IsHermitian :=',
                  f'  Pencils.symmetric_pencil (symmetric {N} {W} task base) (symmetric {N} {W} cost{site} base) p']
    return '\n'.join([*lines,'','end SpectralMenus.GridRates',''])


def bounds():
    lines=['import OneSided',*[f'import Grid{tag}Site{s}{side}{j}' for tag,s,side,_ in REQUESTS for j in range(2)],
           '','namespace SpectralMenus.GridBounds','open GridRates','']
    for tag,s,side,proposals in REQUESTS:
        key=f'{tag}{s}{side}'
        vals=[Fraction(v+int(side=='Hi'),2**40) for v in proposals]
        lines += [f'noncomputable def values{key} (j : Fin 2) : ℝ := if j=0 then {real(vals[0])} else {real(vals[1])}',
                  f'noncomputable def sum{key} : ℝ := {real(sum(vals))}']
        mat=f'Pencils.pencil M.task (M.cost {str(bool(s)).lower()}) p{tag}'
        if side=='Lo':
            lines += [f'theorem bound{key} : ∀ P : ArchiveModel.Preset {N} 2, sum{key}≤(({mat})*P.val).trace := by',
                      f'  have h := OneSided.minimum_lower (by decide : 2≤{N}) (sym{s} p{tag}) values{key} (by',
                      '    intro j; fin_cases j',
                      f'    · exact Grid{tag}Site{s}Lo0.strict_count.le',
                      f'    · exact Grid{tag}Site{s}Lo1.strict_count.le)']
        else:
            lines += [f'theorem bound{key} : ∃ P : ArchiveModel.Preset {N} 2, (({mat})*P.val).trace≤sum{key} := by',
                      f'  have h := OneSided.minimum_upper (by decide : 2≤{N}) (sym{s} p{tag}) values{key} (by',
                      '    intro j; fin_cases j',
                      f'    · exact (by decide : (0:Nat)<1).trans_eq Grid{tag}Site{s}Hi0.strict_count.symm',
                      f'    · exact (by decide : (1:Nat)<2).trans_eq Grid{tag}Site{s}Hi1.strict_count.symm)']
        lines += [f'  have total : (∑ j, values{key} j)=sum{key} := by norm_num [Fin.sum_univ_two,values{key},sum{key}]',
                  '  rwa [total] at h','']
    return '\n'.join([*lines,'end SpectralMenus.GridBounds',''])


def generate():
    base,_,mats=inputs()
    _,prices,overhead=certificate()
    yield 'GridRates',header(prices,overhead)
    for tag,s,side,proposals in REQUESTS:
        for j in range(2):
            yield count_file(base,prices[tag],mats,s,j,side=='Hi',floor_ticks=proposals,tag=tag)
    yield 'GridBounds',bounds()


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    for name,source in generate():
        path=ROOT/(name+'.lean')
        if args.check:
            if path.read_text(encoding='utf8')!=source:
                raise SystemExit(f'{name} differs from the saved grid certificate')
        else:
            path.write_text(source,encoding='utf8')
