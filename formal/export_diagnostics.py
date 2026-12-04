"""Generate exact arithmetic checks for archived structural, SDP and stress diagnostics."""
import argparse
from fractions import Fraction
import json
from export_mirror import DATA, ROOT


def data(name):
    return json.loads((DATA / (name+'.json')).read_text())


def rational(x):
    q=Fraction(x)
    return f'(({q.numerator}:Rat)/{q.denominator})'


def generate():
    lines=['import Mathlib.Tactic.NormNum', '', 'namespace SpectralMenus.Diagnostics','']
    def check(name,statement):
        tactic='decide' if name=='sdp_statuses' else 'norm_num [abs_eq_max_neg,max_def]'
        lines.append(f'theorem {name} : {statement} := by {tactic}')
    theory=data('structural_theory_v1')
    family=theory['interval_certified_kappa_cases']
    if len({(r['kappa'],r['shift']) for r in family})!=12 or len(family)!=12:
        raise ValueError('Duplicate or missing parameter cases')
    for i,r in enumerate(family):
        k,x,lo,hi,sol=map(rational,(r['kappa'],r['exact_fraction'],r['lower'],r['upper'],r['solver_upper']))
        check(f'parameter{i}',f'2<{k} ∧ {x}=1-1/{k} ∧ {lo}≤{x} ∧ {x}≤{hi} ∧ '
              f'10^10*({hi}-{lo})<1 ∧ 10^9*|{sol}-{x}|<1')
    endpoints=theory['numerical_endpoint_checks']
    if len(endpoints)!=54 or len({(r['n'],r['sites'],r['seed'],r['a'],r['b']) for r in endpoints})!=54:
        raise ValueError('Unexpected structural endpoint cases')
    for i,r in enumerate(endpoints):
        a,b,x,y,m=map(rational,(r['a'],r['b'],r['actual'],r['relaxed'],r['midpoint']))
        term=f'0≤{a} ∧ {a}<{b} ∧ {y}≤{x}+2/10^8 ∧ {m}≤2*{y}+2/10^8'
        if r['sites']==1:
            term+=f' ∧ |{x}-{y}|<2/10^8'
        check(f'endpoint{i}',term)
    for i,r in enumerate(data('structural_example')['rows']):
        x=rational({'single': Fraction(1,2),'multi': Fraction(3,4)}[r['model']])
        lo,hi=map(rational,(r['lower'],r['upper']))
        check(f'separation{i}',f'{lo}≤{x} ∧ {x}≤{hi}')
    rows=data('independent_verification')['rows']
    if len(rows)!=12 or len({(r['n'],r['rank'],r['seed']) for r in rows})!=12:
        raise ValueError('Unexpected SDP case set')
    statuses=[]
    for i,r in enumerate(rows):
        if len(r['sdp_statuses'])!=2:
            raise ValueError('Missing SDP site status')
        statuses.extend(r['sdp_statuses'])
        x,y,rot=map(rational,(r['primal'],r['sdp'],r['rotation_error']))
        check(f'independent{i}',f'10^7*|{x}-{y}|<2 ∧ 0≤{rot} ∧ 10^9*{rot}<2')
    if set(statuses)!={'optimal','optimal_inaccurate'}:
        raise ValueError('Unexpected SDP status')
    flags=', '.join(str(s=='optimal_inaccurate').lower() for s in statuses)
    lines.append(f'def inaccurate : List Bool := [{flags}]')
    check('sdp_statuses','inaccurate.length=24 ∧ (inaccurate.filter id).length>0')
    rows=data('stress_oracle')['rows']
    if len(rows)!=20 or len({r['case'] for r in rows})!=20:
        raise ValueError('Unexpected stress case set')
    for i,r in enumerate(rows):
        x,lo,hi,t=map(rational,(r['expected'],r['lower'],r['upper'],r['tol']))
        check(f'stress{i}',f'max |{lo}-{x}| |{hi}-{x}|≤max (5*{t}) (1/10^13)')
    counts=data('interval_arithmetic_checks')['counts']
    for key,expression in [('scalar_operations','5*30*4'),('matrix_entries','2*4+5*3+8*8'),
                           ('eigenvalues','(2+4+8)*3*2'),('objectives','3*3*2')]:
        check('count_'+key,f'({expression}:Nat)={counts[key]}')
    return '\n'.join([*lines,'','end SpectralMenus.Diagnostics',''])


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    path=ROOT/'Diagnostics.lean'
    source=generate()
    if args.check:
        if path.read_text(encoding='utf8')!=source:
            raise SystemExit('Diagnostic inputs differ')
    else:
        path.write_text(source,encoding='utf8')
