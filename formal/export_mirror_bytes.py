"""Bind the mirror proof inputs to the stored little-endian byte literals."""
import argparse
from fractions import Fraction
import hashlib
import zipfile
from export_mirror import DIGEST, ROOT, ZIP, array, payload


def generate():
    if hashlib.sha256(ZIP.read_bytes()).hexdigest()!=DIGEST:
        raise ValueError('Unexpected mirror archive')
    cols=['a','off','off','c']
    fields=[('A',(2,2),[f'A.{x}' for x in cols]),
            ('C',(2,2,2),[f'C{s}.{x}' for s in range(2) for x in cols]),
            ('d',(2,),['d0','d1']),
            ('bases',(2,2,1),[f'u{i}.{axis}' for i in range(2) for axis in ('x','y')]),
            ('segments',(2,2),['0','splitPrice','splitPrice','2']),
            ('upper',(),['2'])]
    lines=['import Binary64','import Mirror','','namespace SpectralMenus.MirrorBytes',
           'open Binary64 Mirror','set_option maxRecDepth 12000','set_option exponentiation.threshold 2048','']
    with zipfile.ZipFile(ZIP) as z:
        rank_type,rank=payload(z,'rank',())
        if rank_type!='<i8' or len(rank)!=8:
            raise ValueError('Unexpected mirror rank encoding')
        lines += [f'theorem saved_rank : littleEndian {list(rank)}=1 := by decide','']
        for name,shape,names in fields:
            descr,data=payload(z,name,shape)
            if descr!='<f8' or len(data)!=8*len(names):
                raise ValueError(f'Unexpected {name} encoding')
            for i,(v,target) in enumerate(zip(array(z,name,shape),names,strict=True)):
                v=Fraction(v)
                raw=list(data[8*i:8*i+8])
                word=int.from_bytes(raw,'little')
                lines += [f'theorem bytes_{name}{i} : decode (littleEndian {raw})=some ({target}:ℝ) := by',
                          f'  have read : littleEndian {raw}={word} := by decide',
                          f'  have check : ticks (littleEndian {raw})*{v.denominator}=({v.numerator}:Int)*2^1074 := by',
                          '    rw [read]; norm_num [ticks,signBit,magnitude,units,fracBase]',
                          f'  convert byte_value (bs:={raw}) (a:={v.numerator}) (b:={v.denominator})',
                          '    (by decide) (by decide) check using 1 <;> norm_num [A,C0,C1,d0,d1,u0,u1,splitPrice]','']
    return '\n'.join([*lines,'end SpectralMenus.MirrorBytes',''])


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    path=ROOT/'MirrorBytes.lean'
    source=generate()
    if args.check:
        if path.read_text(encoding='utf8')!=source:
            raise SystemExit('MirrorBytes differs from the archived array payloads')
    else:
        path.write_text(source,encoding='utf8')
