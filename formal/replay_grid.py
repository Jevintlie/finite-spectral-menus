"""Rebuild one sparse-grid minimax proof and check its bounds against both verifier records."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess

from export_grid_factor import data_module,load_proposal,model_name,modules,prices,threshold_modules
from export_mirror import ROOT
from replay_dense import archive_assertions, lake_environment, replay_sources
from sparse_factor_inputs import read_grid


def grid_assertions(g):
    stem=model_name(g)
    assertions=archive_assertions(stem,2,g.row)
    # A strictly weaker banded upper endpoint can differ from the sparse
    # verifier's endpoint on the identical matrix and saved basis.
    from export_dense_multi import real
    assertions += [f'open SpectralMenus.{stem}Menu in',
                   f'example : {real(g.banded["lower"])} < SpectralMenus.Greedy.optimum model 2 2 ∧ '
                   f'SpectralMenus.Greedy.optimum model 2 2 ≤ {real(g.banded["upper"])} := by',
                   '  obtain ⟨a,b⟩ := minimax; simp only [duration,div_one] at a b',
                   f'  exact ⟨(by norm_num [lower] : {real(g.banded["lower"])}≤lower).trans_lt a,',
                   f'    b.trans (by norm_num [upper] : upper≤{real(g.banded["upper"])})⟩']
    return assertions


def replay_grid(archive,make_proposal=False,proof_format=None,cache_dir=None,thresholds_only=False):
    g=read_grid(archive)
    proposal=load_proposal(g,create=make_proposal)
    if proof_format is None:
        registry=ROOT/'grid_audits.json'
        reports=json.loads(registry.read_text()) if registry.exists() else []
        previous=next((r for r in reports if r['archive']==archive),None)
        proof_format=previous.get('proof_format','original') if previous else 'bounded'
    subprocess.run(['lake','build','MultiCertificate','PackedProducts','BandWords','SparseFrame','OneSided','ChunkProducts'],cwd=ROOT,check=True)
    options=dict(chunked=proof_format!='original',bounded=proof_format=='bounded',small_counts=proof_format=='small-counts')
    def threshold_sources():
        yield data_module(g)
        for tag,site,p in prices(g):
            yield from threshold_modules(g,proposal,tag,site,p,**options)
    sources=threshold_sources() if thresholds_only else modules(g,proposal,**options)
    result=replay_sources(sources,g.row,lake_environment(),[] if thresholds_only else grid_assertions(g),
                          cache_dir=cache_dir,project_imports={'MultiCertificate','BandFactor','PackedProducts','BandWords','SparseFrame','OneSided','ChunkProducts'})
    result['archive']=archive
    result['proof_format']=proof_format
    if thresholds_only:
        result['scope']='spectral thresholds only'
    return result


def verify_receipts(reports):
    seen=set()
    for record in reports:
        name=record['archive']
        if name in seen:
            raise ValueError('Duplicate grid audit receipt for '+name)
        seen.add(name)
        g=read_grid(name)
        if (record['archive_sha256']!=g.row['artifact_sha256']
                or sorted(record['axioms'])!=sorted(['propext','Quot.sound','Classical.choice'])):
            raise ValueError('Grid audit does not match its archive or allowed axioms')
        digest=hashlib.sha256()
        count=0
        fmt=record.get('proof_format','original')
        if 'scope' in record or fmt not in ('original','chunked','bounded','small-counts'):
            raise ValueError('Unknown grid proof format')
        for module,source in modules(g,load_proposal(g),chunked=fmt!='original',bounded=fmt=='bounded',small_counts=fmt=='small-counts'):
            digest.update(module.encode()+b'\0'+hashlib.sha256(source.encode()).digest())
            count+=1
        if digest.hexdigest()!=record['proof_sources_sha256'] or count!=record['modules']:
            raise ValueError('Grid proof sources differ from the kernel audit for '+name)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive')
    parser.add_argument('--propose',action='store_true')
    parser.add_argument('--format',choices=('original','chunked','bounded','small-counts'))
    parser.add_argument('--thresholds-only',action='store_true',help='precompute the independent spectral part of a larger replay')
    parser.add_argument('--cache-dir',type=Path,help='retain kernel-checked module checkpoints for resuming large cases')
    parser.add_argument('--report',type=Path)
    args=parser.parse_args()
    result=replay_grid(args.archive,args.propose,args.format,args.cache_dir,args.thresholds_only)
    print(json.dumps(result),flush=True)
    if args.report:
        args.report.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
