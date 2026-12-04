"""Reuse the verified common pencil and partition for the distinct saved tridiagonal menu."""
import argparse
from fractions import Fraction
import json
import zipfile
from export_path import ARCHIVE, DATA, ROOT
from export_path_bases import generate as bases
from export_path_menu import menu_proofs, real


def sources():
    path=ARCHIVE.with_name(ARCHIVE.name.replace('_sparse.','_tridiagonal.'))
    rows=json.loads((DATA/'sparse_path_certificates_v1/summary.json').read_text())['rows']
    row,=(r for r in rows if r['artifact']==path.name)
    with zipfile.ZipFile(path) as a, zipfile.ZipFile(ARCHIVE) as b:
        if set(a.namelist())!=set(b.namelist()) or any(a.read(k)!=b.read(k) for k in a.namelist() if k!='bases.npy'):
            raise ValueError('The two path runs differ in their physical input or segment partition')
    yield 'PathTriBases',bases(path,row['artifact_sha256'],'PathTriBases')
    lines=['import PathValue','import PathTriBases','','namespace SpectralMenus.PathTriMenu',
           'open PathModel PathTriBases','open PathMenu hiding lower upper saved_menu_upper every_menu_lower '
           'competitorZ competitorW competitorV pair0 pair1',
           'open scoped Matrix','set_option maxHeartbeats 0','set_option maxRecDepth 12000',
           f'noncomputable def lower : ℝ := {real(Fraction(row["lower"]))}',
           f'noncomputable def upper : ℝ := {real(Fraction(row["upper"]))}',
           *menu_proofs(),'',
           'theorem minimax : lower < Greedy.optimum PathValue.model 2 2 ∧ Greedy.optimum PathValue.model 2 2≤upper := by',
           '  apply MinimaxCertificate.optimum_bounds PathValue.model (by norm_num) (by norm_num [lower])',
           '    (by norm_num [upper]) (by decide)','  · intro Q',
           '    obtain ⟨x,l,h,fail⟩ := every_menu_lower Q','    exact ⟨x,⟨l,h⟩,fail⟩',
           '  · obtain ⟨P,Q,_,_,cover⟩ := saved_menu_upper','    refine ⟨![P,Q],?_⟩','    intro x hx',
           '    rcases cover x hx.1 hx.2 with left|right','    · exact ⟨0,left⟩','    · exact ⟨1,right⟩',
           '','end SpectralMenus.PathTriMenu','']
    yield 'PathTriMenu','\n'.join(lines)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    for module,source in sources():
        path=ROOT/(module+'.lean')
        if args.check:
            if path.read_text(encoding='utf8')!=source:
                raise SystemExit(f'{module} differs from the saved tridiagonal run')
        else:
            path.write_text(source,encoding='utf8')
