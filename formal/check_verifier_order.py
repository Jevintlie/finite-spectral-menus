"""Exercise numerical preconditions and the standalone certificate entry point."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from unittest.mock import patch

import numpy as np

IMPLEMENTATION=Path(__file__).resolve().parents[1]/'algorithmic_extension'
sys.path.insert(0,str(IMPLEMENTATION))
from interval_verifier import IntervalVerifier
from banded_verifier import BandedVerifier
from tridiagonal_verifier import TridiagonalVerifier


def minimum(a):
    return IntervalVerifier(a,np.zeros((1,2,2)),[0.],1,1.).branch(0.,0)


def check_domains():
    eye=np.eye(2)
    zero=np.zeros_like(eye)
    basis=eye[:,:1]
    v=IntervalVerifier(eye,[zero],[0.],1,1.)
    def rejected(call):
        try:
            call()
        except (ArithmeticError,ValueError):
            return
        raise AssertionError('Invalid input passed a certificate precondition')
    rejected(lambda: IntervalVerifier(eye,[zero],[0.],3,1.))
    rejected(lambda: IntervalVerifier(eye,[zero],[0.],1.5,1.))
    # The two witness prices are distinct binary64 values but their interval
    # width is too small for its reciprocal to have finite endpoints.
    with np.errstate(over='ignore',invalid='ignore'):
        tiny=2*np.nextafter(0.,1.)
        rejected(lambda: v.pair_lower(0.,tiny,[tiny]))
        with patch.object(v,'objective',return_value=(1.5e308,1.5e308)), \
             patch.object(v,'optimum',return_value=(-1.5e308,-1.5e308)):
            rejected(lambda: v.menu_upper([basis],[[0.,1.]]))
    rejected(lambda: IntervalVerifier([[1.,3.],[0.,1.]],[zero],[0.],1,1.))
    rejected(lambda: v.menu_upper([basis,basis],[[0.,.25],[.75,1.]]))
    rejected(lambda: v.menu_upper([basis,basis,basis],[[0.,.7],[.7,.4],[.4,1.]]))
    rejected(lambda: v.objective(np.zeros((2,1)),0.,0))
    rejected(lambda: v.pair_lower(0.,.5,[.75]))
    eye[:]=0.
    lo,hi=v.branch(0.,0)
    if not lo<=-1<=hi:
        raise AssertionError('Caller mutation changed the verifier model')


def check_replay():
    records=json.loads((IMPLEMENTATION/'results/certificates_v2/summary.json').read_text())
    row=records['rows'][0]
    with tempfile.TemporaryDirectory() as directory:
        root=Path(directory)
        args=[sys.executable,*(['-O'] if sys.flags.optimize else []),'check_certificates.py',
              '--source','results/confirmation_v1','--certificates',str(root)]
        def run(record):
            (root/'summary.json').write_text(json.dumps({'rows':[record]}))
            return subprocess.run(args,cwd=IMPLEMENTATION,capture_output=True,text=True)
        good=run(row)
        if good.returncode:
            raise AssertionError(good.stderr)
        report=root/'standalone_verification.json'
        if json.loads(report.read_text())['cases']!=1:
            raise AssertionError('Unexpected positive replay report')
        report.unlink()
        for changed,message in [(dict(row,artifact_sha256='0'*64),'SHA-256'),
                                (dict(row,pairs=[]),'witness pair')]:
            bad=run(changed)
            if not bad.returncode or message not in bad.stderr or report.exists():
                raise AssertionError('Standalone replay failed to reject the damaged certificate')


if __name__=='__main__':
    check_domains()
    check_replay()
    task=np.diag([1.,0.])
    lo,hi=minimum(task)
    assert lo<=-1<=hi
    with patch.object(np.linalg,'eigh',return_value=(np.array([0.,-1.]),np.eye(2)[:,::-1])):
        try:
            minimum(task)
        except ValueError as error:
            assert 'nondecreasing' in str(error)
        else:
            raise AssertionError('Unordered exact eigenpairs passed the verifier')
    with patch.object(np.linalg,'eigh',return_value=(np.array([-1.,-1.]),np.eye(2)[:,::-1])):
        lo,hi=minimum(np.eye(2))
        assert lo<=-1<=hi
    for cls,solver in [(BandedVerifier,'banded_verifier.eigvals_banded'),
                       (TridiagonalVerifier,'tridiagonal_verifier.eigh_tridiagonal')]:
        model=cls(task,[np.zeros((2,2))],[0.],1,1.)
        with patch(solver,return_value=np.array([])):
            try:
                model.branch(0.,0)
            except ValueError as error:
                assert 'per requested rank index' in str(error)
            else:
                raise AssertionError('Missing sparse eigenvalue accepted')
        lo,hi=model.branch(0.,0)
        assert lo<=-1<=hi
    print('Domain, rank, eigenvalue proposal, and standalone certificate checks passed.')
