"""Verify the domain partition and the one-basis-per-segment contract in all 76 archived menus."""
import argparse
import ast
from fractions import Fraction
import hashlib
import json
import struct
from pathlib import Path
import zipfile

from export_mirror import DATA, ROOT, array, payload
from export_recorded import GROUPS


def shape(z,name):
    with z.open(name+'.npy') as stream:
        if stream.read(8)!=b'\x93NUMPY\x01\x00':
            raise ValueError('Unrecognized NPY header')
        size=int.from_bytes(stream.read(2),'little')
        header=ast.literal_eval(stream.read(size).decode('ascii'))
    dims=header['shape']
    if header['descr']!='<f8' or type(dims) is not tuple or not all(type(i) is int and i>0 for i in dims):
        raise ValueError('Invalid array shape or dtype')
    payload(z,name,dims)
    return dims


def generate():
    dirs={'certificates_v2':'confirmation_v1','dictionary_certificates_v1':'dictionary_comparison_v2',
          'warm_certificates_v1':'warm_confirmation_v1','sparse_path_certificates_v1':'sparse_scaling_v1',
          'sparse_grid_certificates_v1':'sparse_confirmation_v2'}
    records=[]
    layouts=['import WordCertificate','','namespace SpectralMenus.WordLayouts',
             'open WordCertificate Binary64','set_option maxRecDepth 16000','set_option maxHeartbeats 0']
    def read_word(bs):
        if len(bs)!=8:
            raise ValueError('Expected eight little-endian bytes')
        return '(littleEndian ['+','.join(map(str,bs))+'])'
    def vector(words):
        return '!['+','.join(words)+']'
    for group in GROUPS:
        for row in json.loads((DATA/group/'summary.json').read_text())['rows']:
            path=(DATA/dirs[group] if group in dirs else DATA.parent)/row['artifact']
            digest=hashlib.sha256(path.read_bytes()).hexdigest()
            if digest!=row['artifact_sha256']:
                raise ValueError(f'Unexpected archive {path.name}')
            with zipfile.ZipFile(path) as z:
                (nb,n,r),(ns,width)=shape(z,'bases'),shape(z,'segments')
                if width!=2:
                    raise ValueError('Expected endpoint pairs')
                end,=array(z,'upper',())
                rank,=array(z,'rank',())
                points=array(z,'segments',(ns,2))
                fmt,stop=payload(z,'upper',())
                typ,endpoints=payload(z,'segments',(ns,2))
                if fmt!='<f8' or typ!='<f8':
                    raise ValueError('Non-binary64 segment layout')
            if rank.denominator!=1 or list(map(Fraction,points))!=[Fraction(v[key]) for v in row['upper_segments'] for key in ('left','right')]:
                raise ValueError(f'Segment or rank disagreement in {path.name}')
            scale=max(a.denominator for a in [end,*points])
            entries=','.join('('+str(int(a*scale))+','+str(int(b*scale))+')' for a,b in zip(points[::2],points[1::2],strict=True))
            records.append(f'  ⟨{nb},{ns},{n},{r},{int(rank)},{len(row["pairs"])},{len(row["witness_points"])},'
                           f'{scale},{int(end*scale)},[{entries}]⟩')
            idx=len(records)-1
            end_words=[read_word(endpoints[t:t+8]) for t in range(0,len(endpoints),8)]
            def json_word(v):
                return read_word(struct.pack('<d',v))
            layouts.extend([f'-- {group}: {row["artifact"]} (SHA-256 {digest})',
                            f'def q{idx} : Layout {nb} := ⟨{read_word(stop)},{json_word(row["lower"])},{json_word(row["upper"])},',
                            f'  {vector(end_words[::2])},{vector(end_words[1::2])},',
                            f'  {vector([json_word(x) for x in row["witness_points"]])}⟩',
                            f'theorem checked{idx} : valid q{idx}=true := by decide'])
    lines=['import Std','','namespace SpectralMenus.ArchiveShapes','structure Menu where',
           *['  '+x+' : Nat' for x in ('bases','segments','dimension','basisRank','rank','pairs','witnesses','scale')],
           '  finish : Int','  intervals : List (Int × Int)',
           'def complete (stop : Int) : Int → List (Int × Int) → Bool',
           '  | left, [] => decide (left=stop)',
           '  | left, (a,b)::rest => decide (a=left ∧ a≤b) && complete stop b rest',
           'def valid (m : Menu) := decide (0<m.bases ∧ m.bases=m.segments ∧ m.bases=m.intervals.length ∧',
           '  m.rank=m.basisRank ∧ 0<m.rank ∧ m.rank≤m.dimension ∧ m.pairs=m.bases ∧',
           '  m.witnesses=m.bases+1 ∧ 0<m.scale) && complete m.finish 0 m.intervals',
           'def menus : List Menu := [',',\n'.join(records)+']',
           'theorem all_shapes : menus.length=76 ∧ menus.all valid=true := by decide',
           '', 'end SpectralMenus.ArchiveShapes','']
    if len(records)!=76:
        raise ValueError('Unexpected menu inventory')
    return {'ArchiveShapes':'\n'.join(lines),'WordLayouts':'\n'.join([*layouts,'','end SpectralMenus.WordLayouts',''])}


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    for name,source in generate().items():
        path=ROOT/(name+'.lean')
        if args.check:
            if path.read_text(encoding='utf8')!=source:
                raise SystemExit(name+' differs from the archive data')
        else:
            path.write_text(source,encoding='utf8')
