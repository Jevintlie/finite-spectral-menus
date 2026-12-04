"""Export band-factor eigenvalue bounds. All numerical proposals are checked in Lean."""
import argparse
from fractions import Fraction
import gzip
import json
from pathlib import Path

from dense_packed import packed_rows
from export_grid import table
from export_dense_multi import frame_source, menu_source, real, vec
from export_mirror import ROOT
from sparse_factor_inputs import SCALE, TICKS, factor, propose_ticks, propose_witness, read_grid


def model_name(g):
    seed=g.name.split('_seed')[1].split('_')[0]
    return f'BGrid{g.n}R{g.rank}Seed{seed}'


def data_module(g):
    mod=model_name(g)+'Data'
    lines=['import MultiCertificate','import BandFactor','import PackedProducts','import SparseFrame',
           '',f'namespace SpectralMenus.{mod}','open PivotBox PackedBand ArchiveModel',
           f'-- Archived CSR source SHA-256 {g.row["artifact_sha256"]}',
           f'def base : Int := {g.base}']
    for key,h in zip(['task','cost0','cost1'],g.mats,strict=True):
        packed_rows(lines,key,h)
    lines+=['def cost : Fin 2 → Entries := ![cost0,cost1]',
            'noncomputable def overhead : Fin 2 → ℝ := '+vec([real(q) for q in g.overhead]),
            *[f'theorem overhead{i}_eq : overhead ({i}:Fin 2)={real(q)} := rfl' for i,q in enumerate(g.overhead)],
            f'noncomputable def M := MultiCertificate.data {g.n} {g.width} task cost base overhead',
            f'abbrev Preset := ArchiveModel.Preset {g.n} {g.rank}',
            f'noncomputable abbrev L := @effective {g.n} {g.rank} (Fin 2) M','',f'end SpectralMenus.{mod}','']
    return mod,'\n'.join(lines)


def checked_blocks(lines,test,count,leaf=0,start=0):
    if count<=0 or count & (count-1):
        raise ValueError('Expected a power-of-two domain')
    def visit(start,depth):
        ref=f'{test}At{start}D{depth}'
        if depth<=leaf:
            term='by decide'
        else:
            a=visit(start,depth-1)
            b=visit(start+2**(depth-1),depth-1)
            term=f'Bool.and_eq_true_iff.mpr ⟨{a},{b}⟩'
        lines.append(f'theorem {ref} : testBlock {test} {start} {depth}=true := {term}')
        return ref
    return visit(start,count.bit_length()-1)


def word_rows(lines,g,b,d,shift,eta,h,*,parts=None,mod=None,block_size=128):
    n,w=g.n,g.width
    # Each coefficient is an exact signed Gram entry. The accompanying
    # row-word equality checks the complete local polynomial product.
    gram=[[0]*(w+1) for _ in range(n)]
    for i in range(n):
        for gap in range(min(i,w)+1):
            j=i-gap
            gram[i][gap]=sum(b[i][i-k]*d[k]*b[j][j-k] for k in range(max(0,i-w),j+1))
    packed_rows(lines,'stored',gram)
    def radius(a):
        return 1<<max(abs(x) for row in a for x in row).bit_length()
    A,G=radius(b),radius(gram)
    bits=((w+1)*A*A+G).bit_length()
    B=1<<bits
    words=[sum(b[k+j][j]<<(bits*j) for j in range(min(w+1,n-k))) for k in range(n)]
    table(lines,'columns','Int',[f'({hex(v)})' for v in words])
    lines+= [f'def colCheck (i : Nat) := decide (DigitRows.pack {B} {w+1} (BandWords.column legs {n} i)=columns i)',
             f'def wordCheck (i : Nat) := decide (BandWords.rowWord {B} {w} i legs signAt columns=',
             f'  DigitRows.pack {B} {2*w+1} (BandWords.output {n} {w} stored i))',
             f'def errCheck (i : Nat) := decide (BandWords.storedRow {n} {w} ({h}) stored ({shift}) i≤{eta})']
    depth=n.bit_length()-1
    proofs=[]
    checks=['colCheck','wordCheck','errCheck']
    if parts is not None:
        def close(body):
            return '\n'.join([*body,'',f'end SpectralMenus.{mod}',''])
        def start(imports):
            return [*['import '+m for m in imports],'',f'namespace SpectralMenus.{mod}',
                    f'open PivotBox PackedBand PackedTrace {model_name(g)}Data',
                    'set_option maxHeartbeats 0','set_option maxRecDepth 50000']
        parts.append((mod+'Words',close(lines)))
        block=min(n,block_size)
        names=[]
        for first in range(0,n,block):
            part=mod+f'Rows{first}'
            body=start([mod+'Words'])
            for test in checks:
                checked_blocks(body,test,block,leaf=1,start=first)
            parts.append((part,close(body)))
            names.append(part)
        lines[:]=start(names)
    for test in checks:
        if parts is None:
            proof=checked_blocks(lines,test,n,leaf=3)
        else:
            for level in range(block.bit_length(),depth+1):
                for first in range(0,n,2**level):
                    lines.append(f'theorem {test}At{first}D{level} : testBlock {test} {first} {level}=true := '
                                 f'Bool.and_eq_true_iff.mpr ⟨{test}At{first}D{level-1},{test}At{first+2**(level-1)}D{level-1}⟩')
            proof=f'{test}At0D{depth}'
        proofs.append(f'(fun i hi => of_decide_eq_true (block_sound {test} 0 {depth} {proof} i (Nat.zero_le _) hi))')
    lines+= [f'theorem gram_ok : ∀ i<{n}, ∀ j<{n}, BandFactor.signedGram {n} {w} legs signAt i j=coeff stored {w} i j :=',
             f'  @BandWords.checked_gram {n} {w} legs stored signAt columns {B} {A} {G}',
             '  (by decide) (by decide) (by decide) (by decide)',
             f'  (fun i _ j _ => BandWords.digit_bound legsWords (bits:={A.bit_length()}) (radius:={A}) (by decide) i j)',
             f'  (fun i _ j _ => BandWords.digit_bound storedWords (bits:={G.bit_length()}) (radius:={G}) (by decide) i j)',
             '  (by intro i hi; unfold signAt; split_ifs <;> decide)',
             f'  {proofs[0]} {proofs[1]}',
             f'theorem rows_ok (i : Nat) (hi : i<{n}) : BandFactor.rowError {n} {w} ({h}) legs signAt ({shift}) i≤{eta} := by',
             f'  rw [BandWords.error_of_gram _ _ stored _ _ gram_ok hi]',
             f'  exact of_decide_eq_true (block_sound errCheck 0 {depth} errCheckAt0D{depth} i (Nat.zero_le _) hi)']
    return 'rows_ok'


def count_module(g,tag,p,site,j,tick,*,packed=None,parts=None,block_size=128):
    name=model_name(g)
    mod=f'{name}{tag}Lo{j}'
    n,w=g.n,g.width
    shift=tick*(SCALE**2//TICKS)
    b,d,eta=factor(g.integer_pencil(site,p),shift)
    negative=[i for i,v in enumerate(d) if v<0]
    if len(negative)>j:
        raise ValueError('Too many negative signs for this lower bound')
    lo=Fraction(shift-eta,SCALE**2)
    z=SCALE**2//(g.base*p.denominator)
    depth=n.bit_length()-1
    if packed is None:
        packed=g.n>=512 or (g.n>=256 and g.rank>=8)
    lines=['import '+name+'Data','',f'namespace SpectralMenus.{mod}',
           f'open PivotBox PackedBand PackedTrace {name}Data',
           'set_option maxHeartbeats 0','set_option maxRecDepth 50000']
    packed_rows(lines,'legs',b)
    if packed:
        lines.insert(1,'import BandWords')
    # There are at most rank-1 negative columns. Their exact finite set
    # avoids enumerating the complement to check a 4096-dimensional count.
    members='{'+','.join(str(k) for k in negative)+'}' if negative else '∅'
    lines += [f'def negCols : Finset (Fin {n}) := {members}',
              f'def signAt (i : Nat) : Int := if h : i<{n} then (if ⟨i,h⟩ ∈ negCols then -1 else 1) else 1',
              f'theorem signs_eq : (Finset.univ.filter fun i : Fin {n} => signAt i<0)=negCols := by',
              '  ext i; by_cases h : i ∈ negCols <;> simp [signAt,i.isLt,h]',
              f'noncomputable def price : ℝ := {real(p)}',
              f'noncomputable def H := Pencils.pencil (matrix {n} {w} task base) (matrix {n} {w} cost{site} base) price',
              'theorem sym : H.IsHermitian := Pencils.symmetric_pencil (symmetric ..) (symmetric ..) price',
              f'noncomputable def threshold : ℝ := {real(lo)}',
              f'def test (i : Nat) := decide (BandFactor.rowError {n} {w}',
              f'  (IntegerDual.priced task cost{site} {p.denominator} {p.numerator} {z}) legs signAt ({shift}) i≤{eta})']
    if packed:
        h=f'IntegerDual.priced task cost{site} {p.denominator} {p.numerator} {z}'
        checked=word_rows(lines,g,b,d,shift,eta,h,parts=parts,mod=mod,block_size=block_size)
    else:
        replay=checked_blocks(lines,'test',n)
        checked=f'(fun i hi => of_decide_eq_true (block_sound test 0 {depth} {replay} i (Nat.zero_le _) hi))'
    lines += [f'theorem count_le : (Finset.univ.filter fun i => sym.eigenvalues i<threshold).card≤{j} := by',
              f'  have raw := BandFactor.priced_lower (n:={n}) (w:={w}) task cost{site} legs signAt base',
              f'    {p.denominator} {p.numerator} {z} {SCALE} ({shift}) {eta} (by decide) (by decide) (by decide) (by decide)',
              f'    {checked}',
              f'  have ep : (({p.numerator}:Int):ℝ)/(({p.denominator}:Int):ℝ)=price := by norm_num [price]',
              f'  have et : (((({shift}:Int)-{eta}):Int):ℝ)/(({SCALE}:Int):ℝ)^2=threshold := by norm_num [threshold]',
              '  dsimp only at raw; rw [ep,et,signs_eq] at raw',
              f'  exact raw.trans (by decide : negCols.card≤{j})','',f'end SpectralMenus.{mod}','']
    return mod,'\n'.join(lines),lo


def prices(g):
    for i,p in enumerate(g.cuts):
        for s in range(2):
            yield f'E{i}S{s}',s,p
    for i,pair in enumerate(g.row['pairs']):
        if [Fraction(pair[k]) for k in ('left','right')]!=g.points[i:i+2] or len(pair['dual_prices'])!=2:
            raise ValueError('Unexpected dual prices or witness partition')
        for s,q in enumerate(pair['dual_prices']):
            yield f'D{i}S{s}',s,Fraction(q)


def freeze(g):
    return {'archive':g.name,'sha256':g.row['artifact_sha256'],
            'ticks':{tag:propose_ticks(g,s,p) for tag,s,p in prices(g)},
            'witnesses':[propose_witness(g,p) for p in g.points]}


def proposal_path(g):
    return ROOT/'grid_factor_proposals'/(model_name(g)+'.json.gz')


def load_proposal(g,*,create=False):
    path=proposal_path(g)
    if create and not path.exists():
        path.parent.mkdir(exist_ok=True)
        raw=json.dumps(freeze(g),separators=(',',':')).encode()
        from tempfile import NamedTemporaryFile
        with NamedTemporaryFile(dir=path.parent,delete=False) as stream:
            stream.write(gzip.compress(raw,mtime=0))
        Path(stream.name).replace(path)
    return json.loads(gzip.decompress(path.read_bytes()))


def floor_module(g,tag,site,p,counts):
    name=model_name(g)
    mod=name+tag
    refs=[m for m,_,_ in counts]
    total=sum(q for _,_,q in counts)
    value=total+p*g.overhead[site]
    first=refs[0]
    lines=['import OneSided',*['import '+m for m in refs],'',f'namespace SpectralMenus.{mod}',
           f'open ArchiveModel {name}Data','set_option maxHeartbeats 0',
           f'noncomputable def price : ℝ := {real(p)}',f'noncomputable def value : ℝ := {real(value)}',
           f'noncomputable def vals : Fin {g.rank} → ℝ := '+vec([m+'.threshold' for m in refs]),
           f'theorem total : ∑ j,vals j={real(total)} := by',
           '  norm_num [Fin.sum_univ_succ,vals,'+','.join(m+'.threshold' for m in refs)+']',
           f'theorem floor (P : Preset) : value≤(branch M ({site}:Fin 2) P).eval price := by',
           f'  have h := OneSided.minimum_lower (by decide : {g.rank}≤{g.n}) {first}.sym vals (by',
           '    intro j; fin_cases j',*['    · exact '+m+'.count_le' for m in refs]]
    lines[-1]+=') P'
    lines += ['  rw [total] at h','  rw [eval_branch]',
              f'  change value≤({first}.H*P.val).trace+price*{real(g.overhead[site])}',
              f'  exact (by norm_num [value,price] : value≤{real(total)}+price*{real(g.overhead[site])}).trans (add_le_add_right h _)',
              '',f'end SpectralMenus.{mod}','']
    return mod,'\n'.join(lines),value


def threshold_modules(g,proposal,tag,site,p,*,chunked,bounded,small_counts):
    ticks=proposal['ticks'][tag]
    if len(ticks)!=g.rank:
        raise ValueError('Missing spectral proposal')
    counts=[]
    for j,tick in enumerate(ticks):
        parts=[] if bounded or (chunked and g.n>=1024) else None
        m,src,threshold=count_module(g,tag,p,site,j,tick,packed=True if chunked else None,
                                     parts=parts,block_size=16 if small_counts else 32 if bounded else 128)
        if parts:
            yield from parts
        yield m,src
        counts.append((m,None,threshold))
    m,src,value=floor_module(g,tag,site,p,counts)
    yield m,src
    return value


def modules(g,proposal,*,chunked=False,bounded=False,small_counts=False):
    if (proposal['archive'],proposal['sha256'])!=(g.name,g.row['artifact_sha256']):
        raise ValueError('Proposal does not identify this archive')
    name=model_name(g)
    yield data_module(g)
    saved=[]
    witnesses=[]
    def emit_frame(tag,u,scale):
        if chunked:
            from grid_frames import frame_modules
            return (yield from frame_modules(name,tag,u,scale,g,bounded=bounded))
        src,coeff=frame_source(name,tag,u,g.mats,g.base,g.overhead,scale,band_width=g.width)
        yield name+tag,src
        return coeff
    for i in range(2):
        u,scale=g.saved_frame(i)
        co=yield from emit_frame(f'U{i}',u,scale)
        saved.append(co[g.row['upper_segments'][i]['site']])
    for i,(p,(site,u)) in enumerate(zip(g.points,proposal['witnesses'],strict=True)):
        if len(u)!=g.n or any(len(line)!=g.rank for line in u) or site not in (0,1):
            raise ValueError('Invalid proposed witness')
        co=yield from emit_frame(f'V{i}',u,1)
        a,c=co[site]
        witnesses.append((site,a+c*p))
    endpoints=[[],[],[]]
    dual=[[],[]]
    for tag,site,p in prices(g):
        value=yield from threshold_modules(g,proposal,tag,site,p,chunked=chunked,bounded=bounded,small_counts=small_counts)
        i=int(tag[1])
        if tag.startswith('E'):
            endpoints[i].append(value)
        else:
            dual[i].append((p,value))
    ends=list(map(min,endpoints))
    lo,hi=Fraction(g.row['lower']),Fraction(g.row['upper'])
    if lo<Fraction(g.banded['lower']) or hi>Fraction(g.banded['upper']):
        raise ValueError('A second verifier record needs a tighter bound')
    for i,(a,c) in enumerate(saved):
        for j in (i,i+1):
            if a+c*g.cuts[j]>ends[j]+hi:
                raise ValueError(f'Insufficient segment margin at cut {j}')
    for i,pair in enumerate(dual):
        for p,v in pair:
            w=(p-g.points[i])/(g.points[i+1]-g.points[i])
            if not 0<=w<=1 or (1-w)*witnesses[i][1]+w*witnesses[i+1][1]+lo>=v:
                raise ValueError(f'Insufficient pair margin at pair {i}')
    yield name+'Menu',menu_source(name,g.cuts,g.points,ends,dual,witnesses,g.row)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive')
    parser.add_argument('--freeze',action='store_true')
    parser.add_argument('--proposal-only',action='store_true')
    parser.add_argument('--output',type=Path,default=ROOT)
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    g=read_grid(args.archive)
    proposal=load_proposal(g,create=args.freeze or args.proposal_only)
    if args.proposal_only:
        raise SystemExit(0)
    args.output.mkdir(exist_ok=True,parents=True)
    for m,src in modules(g,proposal):
        out=args.output/(m+'.lean')
        if args.check:
            if out.read_text(encoding='utf8')!=src:
                raise SystemExit(f'{m} differs from the regenerated grid evidence')
        else:
            out.write_text(src,encoding='utf8')
