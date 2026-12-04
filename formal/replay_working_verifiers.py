"""Run the working numerical verifiers against all 76 frozen records in temporary directories."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

from export_mirror import DATA


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--workers',type=int,default=1)
    args=parser.parse_args()
    impl=DATA.parent
    count=0
    groups=[
        ('certificates_v2','confirmation_v1','check_certificates.py'),
        ('warm_certificates_v1','warm_confirmation_v1','check_certificates.py'),
        ('dictionary_certificates_v1','dictionary_comparison_v2','check_certificates.py'),
        ('sparse_grid_certificates_v1','sparse_confirmation_v2','check_sparse_certificates.py'),
        ('sparse_path_certificates_v1','sparse_scaling_v1','check_sparse_certificates.py'),
    ]
    for group,source,checker in groups:
        with tempfile.TemporaryDirectory() as name:
            dest=Path(name)
            shutil.copyfile(DATA/group/'summary.json',dest/'summary.json')
            subprocess.run([sys.executable,checker,'--source',str(DATA/source),'--certificates',name],cwd=impl,check=True)
            original=json.loads((dest/'summary.json').read_text())
            replay=json.loads((dest/'standalone_verification.json').read_text())
            if replay['cases']!=len(original['rows']) or len(replay['rows'])!=replay['cases']:
                raise ValueError(group+' did not replay every numerical certificate')
            count+=replay['cases']
            print('Replayed',group,replay['cases'],flush=True)
    sys.path.insert(0,str(impl))
    from banded_certificate_support import verify_records
    records=json.loads((DATA/'banded_certificates_v2'/'summary.json').read_text())['rows']
    checked=verify_records(impl,records,workers=args.workers)
    for old,new in zip(records,checked,strict=True):
        if new['artifact']!=old['artifact'] or new['upper']>old['upper'] or new['gap']>old['gap']:
            raise ValueError('Banded numerical replay disagrees with '+old['artifact'])
    if len(records)!=14 or count+len(records)!=76:
        raise ValueError('Unexpected numerical certificate inventory')
    print(json.dumps({'working_verifier_records':count+len(records),'status':'passed'}),flush=True)


if __name__=='__main__':
    main()
