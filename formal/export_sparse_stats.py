"""Check the displayed sparse benchmark tables against the recorded run times."""
import argparse
from fractions import Fraction
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ART = ROOT.parent / 'algorithmic_extension'
HASHES = {
    ('sparse_confirmation_v2', 'runs.jsonl'): 'fb0125583eea5ca9f4af208871f21912d4af959929d5710d2fc68f423a42df96',
    ('sparse_confirmation_v2', 'analysis.json'): 'f6ec5301715f5b8a365dbd0c9f4ea5f75f7d47d73e7f7368bda72cf640cd254c',
    ('sparse_scaling_v1', 'runs.jsonl'): '8c16ebad6de8e6bfdb3db5efa8a398b130faef93947030ce6ca83c5fd7e46f24',
    ('sparse_scaling_v1', 'analysis.json'): 'c6dd10fca59c0961a5c42013486fa339db57300a787086cbafa809fdb4aaf0d1',
}


def read(study, name):
    path = ART / 'results' / study / name
    if hashlib.sha256(path.read_bytes()).hexdigest() != HASHES[study, name]:
        raise ValueError(f'Unexpected digest for {path}')
    if name.endswith('jsonl'):
        return list(map(json.loads, path.read_text().splitlines()))
    return json.loads(path.read_text())


def table(name):
    path = ART / 'manuscript' / 'tables' / name
    return [[x.strip() for x in s.split('&')] for line in path.read_text().splitlines()
            if (s := line.strip().removesuffix(r'\\').strip()) and s[:1].isalnum()
            and '&' in s and not s.startswith('Graph')]


def ticks(value, scale):
    num = Fraction(value)*scale
    if num.denominator != 1:
        raise ValueError('Inexact fixed-point conversion')
    return num.numerator


def list_of(items):
    return '['+', '.join(map(str, items))+']'


def generate():
    confirm = read('sparse_confirmation_v2','runs.jsonl')
    screen = read('sparse_scaling_v1','runs.jsonl')
    refs = read('sparse_confirmation_v2','analysis.json')['saved_menu_checks']
    refs += read('sparse_scaling_v1','analysis.json')['checks']
    if len(confirm)!=72 or len(screen)!=7 or len(refs)!=31 or any(
            r['status']!='PASS_EXECUTION' or r['seconds']<=0 for r in confirm+screen):
        raise ValueError('Unexpected sparse run population')
    tscale = max(Fraction(r['seconds']).denominator for r in confirm+screen)
    lines = ['import TimeRatio', '', 'namespace SpectralMenus.SparseStats', 'open Timing',
             'set_option maxRecDepth 16000', '', f'def timeScale : Nat := {tscale}',
             '-- One hundredth is ten thousandths. Rescale the divisor before rounding.',
             'def hundredths (x : SampleRatio) (t : Nat) := rounds (x.1,10*x.2) t',
             'def tenths (x : SampleRatio) (t : Nat) := rounds (x.1,100*x.2) t', '']
    keys = {(r['n'],r['rank'],r['seed'],r['method'],r['repeat']):r for r in confirm}
    cells = table('sparse.tex')
    grouped = {128:[],256:[],512:[]}
    expected = {(n,r,s) for n in grouped for r in [2,8] for s in [6400,6401]}
    if {tuple(map(int,row[:3])) for row in cells} != expected or len(cells)!=len(expected):
        raise ValueError('Unexpected sparse confirmation table')
    for dim,rank,seed,dense_time,sparse_time,ratio in cells:
        n,r,s = map(int,(dim,rank,seed))
        name = f'n{n}r{r}s{s}'
        for method,displayed in [('dense_partial',dense_time),('sparse',sparse_time)]:
            times = [ticks(keys[n,r,s,method,i]['seconds'],tscale) for i in range(3)]
            ident = name+method
            lines += [f'def {ident} := middle ' + ' '.join(map(str,times)),
                      f'theorem {ident}_seconds : hundredths ({ident},timeScale) {ticks(displayed,100)}=true := by decide']
        lines += [f'def {name} : SampleRatio := ({name}dense_partial,{name}sparse)',
                  f'theorem {name}_ratio : hundredths {name} {ticks(ratio,100)}=true := by decide','']
        grouped[n].append(name)
    for n,med in [(128,259),(256,564),(512,1853)]:
        lines += [f'def cells{n} := {list_of(grouped[n])}',
                  f'theorem median{n} : rounds (median cells{n}) {med}=true := by decide']
    lines += ['theorem median_all : rounds (median (cells128++cells256++cells512)) 564=true := by decide','']
    labels={'CSR/ARPACK':'sparse','Dense partial':'dense_partial','Tridiagonal':'tridiagonal'}
    scale_table = table('sparse_scaling.tex')
    if len(scale_table)!=len(screen):
        raise ValueError('Unexpected scaling table length')
    for (graph,dim,label,sec,mib), row in zip(scale_table,screen,strict=True):
        key = row['geometry'],row['n'],row['method']
        if key!=(graph.lower(),int(dim),labels[label]):
            raise ValueError('Scaling table row mismatch')
        name = ''.join(map(str,key))
        tick = ticks(row['seconds'],tscale)
        storage = '+'.join(str(row[k]) for k in ('input_bytes','spectrum_bytes_peak','sample_bytes'))
        lines += [f'def {name} : Nat := {tick}',
                  f'theorem {name}_seconds : hundredths ({name},timeScale) {ticks(sec,100)}=true := by decide',
                  f'theorem {name}_MiB : tenths ({storage},2^20) {ticks(mib,10)}=true := by decide']
    counts = [r['fallback_count'] for r in confirm+screen if r['method']=='sparse']
    lines += ['theorem grid1024_ratio : hundredths (grid1024dense_partial,grid1024sparse) 759=true := by decide',
              f'def sparseFallbacks : List Nat := {list_of(counts)}',
              'theorem zero_fallbacks : sparseFallbacks.length=40 ∧ sparseFallbacks.sum=0 := by decide','']
    saved = {r['case']+'_'+r['method']+'.npz':r for r in confirm if r['repeat']==0}
    saved.update({r['artifact']:r for r in screen})
    if set(saved)!={r['artifact'] for r in refs} or len(saved)!=len(refs):
        raise ValueError('Unexpected independent loss comparisons')
    loss_scale=max(Fraction(r['loss']).denominator for r in [*saved.values(),*refs])
    pairs = [f"({ticks(saved[r['artifact']]['loss'],loss_scale)},{ticks(r['loss'],loss_scale)})" for r in refs]
    lines += [f'def lossPairs : List (Nat × Nat) := {list_of(pairs)}',
              'def maxDifference := (lossPairs.map (fun (x,y) => max x y - min x y)).foldl max 0',
              f'theorem max_loss_difference : tenths (maxDifference*10^14,{loss_scale}) 25=true := by decide',
              '', 'end SpectralMenus.SparseStats','']
    return '\n'.join(lines)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    path = ROOT/'SparseStats.lean'
    source = generate()
    if args.check:
        if path.read_text(encoding='utf8')!=source:
            raise SystemExit('SparseStats.lean differs from the run logs and manuscript tables')
    else:
        path.write_text(source,encoding='utf8')
