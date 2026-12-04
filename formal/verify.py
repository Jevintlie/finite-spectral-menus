"""Bind the proof inputs to v9 and inspect every default target's kernel environment."""
from pathlib import Path
import argparse
import json
import subprocess
import sys
import tempfile
import tomllib
from export_mirror import DATA

root = Path(__file__).resolve().parent


def run(args):
    subprocess.run(args, cwd=root, check=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--all-archives',action='store_true',help='also recompile every streaming dense and grid certificate')
    parser.add_argument('--live-controls',action='store_true',help='rerun the NumPy/SciPy development controls and compare their words')
    args=parser.parse_args()
    if not __debug__:
        raise RuntimeError('The archived exporters require Python assertions to be enabled')
    run([sys.executable, 'export_recorded.py', '--check'])
    run([sys.executable, 'export_archive_shapes.py', '--check'])
    run([sys.executable, 'export_mirror.py', '--check'])
    run([sys.executable, 'export_mirror_bytes.py', '--check'])
    run([sys.executable, 'export_controls.py', '--check'])
    run([sys.executable, 'export_path.py', '--check'])
    run([sys.executable, 'export_path_bases.py', '--check'])
    run([sys.executable, 'export_path_prices.py', '--check'])
    run([sys.executable, 'export_path_menu.py', '--check'])
    run([sys.executable, 'export_timing.py', '--check'])
    run([sys.executable, 'export_sparse_stats.py', '--check'])
    run([sys.executable, 'export_dictionary_stats.py', '--check'])
    run([sys.executable, 'export_diagnostics.py', '--check'])
    run([sys.executable, 'export_primitive_tests.py', '--check'])
    run([sys.executable, 'export_interval_expr.py', '--check'])
    run([sys.executable, 'export_matrix_expr.py', '--check'])
    run([sys.executable, 'export_sturm_loop.py', '--check'])
    run([sys.executable, 'export_menu_reductions.py', '--check'])
    run([sys.executable, 'export_band_tests.py', '--check'])
    if args.live_controls:
        run([sys.executable,'check_dense_broadcast.py'])
        run([sys.executable, 'replay_dense_execution.py', 'certificates_v2',
             'mirror_K2_reused.npz', '--screen'])
        run([sys.executable, 'check_tridiagonal_branch.py'])
        run([sys.executable, 'check_banded_branch.py'])
        run([sys.executable,'check_verifier_order.py'])
        run([sys.executable,'-O','check_verifier_order.py'])
        run([sys.executable,'export_primitive_tests.py','--check-current'])
        run([sys.executable,'export_band_tests.py','--capture','--check'])
        run([sys.executable,'replay_control_history.py','--capture','--check'])
    run([sys.executable, 'export_site_tests.py', '--check'])
    run([sys.executable, 'export_path_tri.py', '--check'])
    for site in range(18):
        run(['lake', 'build', f'PrimitiveSite{site}'])
    for family,count in [('BandTestCounts',24),('BandTestSite',16)]:
        for i in range(count):
            run(['lake','build',family+str(i)])
    run(['lake','build','BandTestSums'])
    run(['lake', 'build', 'PathTriMenu'])
    run([sys.executable, 'export_grid.py', '--check'])
    run([sys.executable, 'export_grid_bases.py', '--check'])
    run([sys.executable, 'export_grid_prices.py', '--check'])
    run([sys.executable, 'export_grid_menu.py', '--check'])
    run([sys.executable, 'export_dense_ray.py', '--check'])
    run([sys.executable, 'export_dense_multi.py', '--check'])
    from export_dense_multi import cases, generate
    from decimal import localcontext
    with localcontext() as context:
        context.prec = 80
        for case in cases():
            for module, _ in generate(case):
                run(['lake', 'build', module])
    from export_dense_ray import records as dense_ray_records
    for module, *_ in dense_ray_records():
        run(['lake','build',module])
    # Each raw path replay holds thousands of kernel-checked integer operations.
    # Build these sequentially to bound peak memory on a laptop.
    for module in ('PathBases', 'PathZero', 'PathEnd', 'PathWitnessOne', 'PathWitnessTwo',
                   'PathDual0Site0', 'PathDual0Site1', 'PathDual1Site0', 'PathDual1Site1'):
        run(['lake', 'build', module])
    for site in range(2):
        for j in range(2):
            for side in ('Hi','Lo'):
                run(['lake','build',f'GridSite{site}{side}{j}'])
    from export_grid_prices import REQUESTS
    for tag,site,side,_ in REQUESTS:
        for j in range(2):
            run(['lake','build',f'Grid{tag}Site{site}{side}{j}'])
    run(['lake','build','GridBases'])
    run([sys.executable,'export_long_path.py','--check'])
    run([sys.executable,'export_long_menu.py','--check'])
    from export_long_path import modules as long_counts, inputs as long_inputs
    from export_long_menu import modules as long_menus
    for collection in (long_counts,long_menus):
        for module,_ in collection():
            run(['lake','build',module])
    from export_grid_factor import modules as grid_modules, model_name
    from sparse_factor_inputs import read_grid
    import gzip
    grid=read_grid('grid_n128_r2_s2_seed6401_sparse.npz')
    run([sys.executable,'export_grid_factor.py',grid.name,'--check'])
    proposal=json.loads(gzip.decompress((root/'grid_factor_proposals'/(model_name(grid)+'.json.gz')).read_bytes()))
    for module,_ in grid_modules(grid,proposal):
        run(['lake','build',module])
    run(['lake', 'build'])
    modules = tomllib.loads((root / 'lakefile.toml').read_text())['defaultTargets']
    from replay_grid import grid_assertions,verify_receipts
    rows=json.loads((DATA/'banded_certificates_v2'/'summary.json').read_text())['rows']
    names=[Path(row['artifact']).name for row in rows]
    if len(set(names))!=14 or len(names)!=14:
        raise ValueError('Unexpected inventory of grid artifacts')
    built_in={'grid_n128_r2_s2_seed6400_sparse.npz','grid_n128_r2_s2_seed6401_sparse.npz'}
    grid_receipts=json.loads((root/'grid_audits.json').read_text())
    if not built_in.issubset(names) or {r['archive'] for r in grid_receipts} != set(names)-built_in:
        raise ValueError('Grid audit receipts do not cover the archives outside the default build')
    verify_receipts(grid_receipts)
    from replay_dense import archive_assertions,verify_dense_receipts
    verify_dense_receipts(json.loads((root/'multisite_audits.json').read_text()))
    from replay_control_history import verify_receipts as verify_history_receipts
    verify_history_receipts(json.loads((root/'control_history_audits.json').read_text()))
    assertions=grid_assertions(grid)
    for stem,row in zip(('LongPathCSR','LongPathTri'),long_inputs()[-1],strict=True):
        assertions.extend(archive_assertions(stem,2,row))
    report = audit_modules(modules,assertions=assertions)
    print(json.dumps({**report, 'recorded_data_regeneration': 'passed'}))
    if args.all_archives:
        if args.live_controls:
            run([sys.executable,'replay_working_verifiers.py'])
        run([sys.executable,'replay_control_history.py','--replay'])
        run([sys.executable,'replay_dense.py'])
        for name in sorted(set(names)-built_in):
            run([sys.executable,'replay_grid.py',name])
        print(json.dumps({'all_dense_and_sparse_archive_replays':'passed'}))


def audit_modules(modules, *, directory=None, environment=None, assertions=()):
    if not modules or len(modules)!=len(set(modules)):
        raise ValueError('Missing or duplicate proof modules')
    commands = ['import Lean.Elab.Command', 'import Lean.Util.CollectAxioms',
                *[f'import {module}' for module in modules]]
    commands.extend(assertions)
    commands.append((root/'axiom_audit.lean.in').read_text(encoding='utf8'))
    commands.append('run_cmd auditModules ['+', '.join('`'+m for m in modules)+']')
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / 'Audit.lean'
        path.write_text('\n'.join(commands), encoding='utf8')
        command = ['lake', 'env', 'lean'] if environment is None else ['lean', '-j', '1']
        process = subprocess.run([*command, str(path)], cwd=directory or root, env=environment,
                                 capture_output=True, encoding='utf8', errors='strict')
        out = process.stdout
        if process.returncode:
            raise ValueError(process.stderr + out[-12000:])
    rows=[json.loads(line[6:]) for line in out.splitlines() if line.startswith('AUDIT ')]
    if len(rows)!=1 or rows[0]['modules']!=len(modules):
        raise ValueError('Incomplete Lean environment audit')
    return rows[0]


if __name__ == '__main__':
    main()
