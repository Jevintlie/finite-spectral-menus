# Lean companion for Finite Menus of Spectral Subspaces

The proofs accompany [release 1.1.1](https://github.com/Jevintlie/finite-spectral-menus/releases/tag/v1.1.1). Use Lean 4.19.0 and the mathlib revision pinned in `lake-manifest.json`.

## Reproduce

From this directory, with the pinned Lean toolchain available through Lake and Python 3.11 or later, run:

```sh
lake exe cache get Mathlib.LinearAlgebra.Matrix.Spectrum Mathlib.LinearAlgebra.Matrix.Trace Mathlib.Data.Matrix.ColumnRowPartitioned Mathlib.Analysis.Analytic.IsolatedZeros Mathlib.Analysis.Calculus.LocalExtr.Basic Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Analysis.SpecialFunctions.Pow.Continuity Mathlib.Tactic.LinearCombination Mathlib.Tactic.FinCases Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Algebra.CharP.Algebra Mathlib.FieldTheory.Perfect Mathlib.RingTheory.Localization.Integral Mathlib.Analysis.Calculus.Deriv.Polynomial Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic Mathlib.Algebra.Squarefree.Basic Mathlib.LinearAlgebra.Matrix.PosDef Mathlib.Data.Real.StarOrdered
python verify.py
```

Lake can build missing dependencies from source. The verifier regenerates the proof data and inspects every safe kernel declaration in each default target's compiled environment. This includes definitions, private lemmas and generated theorems. It follows dependencies transitively and permits only `propext`, `Classical.choice` and `Quot.sound`. It rejects source-level unsafe declarations. The exporters use the Python standard library. Run them inside the checkout so that the sibling directory `../algorithmic_extension/results` is available.

## Check the decision in the paper

The designer fixes the menu. The operator sees the price and picks an entry.
Start with the decision order and the two matrix examples in the [manuscript](../algorithmic_extension/manuscript/main.pdf).

| Question | Lean declaration |
| --- | --- |
| Which inputs determine the cost? | `PaperObjective.siteCost` takes the shared task matrix, site matrix, site overhead, projector and price. `presetCost` minimizes over sites and `adaptive` minimizes over projectors. |
| Which projectors are admitted? | `preset_rank` proves that the rank equals the prescribed integer. `preset_nonempty` constructs a feasible projector for every rank at most the dimension. |
| Which choice can depend on price? | `least_fixed_tolerance` puts the tuple before the universal price and the index after it. `price_first` gives exactly zero when the projector can be chosen afresh. |
| Do the definitions agree at the optimum? | `menuLoss_eq` and `bestMenu_eq` identify the two objectives. `bestMenu_attained` supplies an attaining menu. |
| Which families appear in the bound? | `relaxed_iff_convexHull` identifies finite line mixtures with Mathlib's convex hull of coefficient pairs. `globallyOptimal_iff` includes every projector attaining the adaptive cost at some price. `factor_two` places the matrix-defined optimum between the two comparison values. |
| Can identical adaptive curves hide a different cost of commitment? | `PaperSeparation.matrix_separation` proves the shared curve and the exact one-entry regrets of 1/2 and 3/4 from the two sets of matrices. |
| How many slope-gap prices can a common eigenbasis produce? | [StructuredMenus.lean](StructuredMenus.lean) proves the physical gap count plus one is at most the number of coordinate rank subsets, using an attaining finite dictionary. |
| Why does the shared reward matter? | [SiteDependentExample.lean](SiteDependentExample.lean) computes the adaptive value from two diagonal site models and exhibits endpoint regrets of zero and midpoint regret of one half. |

Read [PaperObjective.lean](PaperObjective.lean) and [PaperSeparation.lean](PaperSeparation.lean) together.
From this directory, `lake build PaperObjective PaperSeparation` checks just these targets and their dependencies.
These statements concern the mathematical objective. The numerical implementation and timing records have separate coverage below.

## Manuscript claims

For the three-coordinate, three-site example, `ThreeSites.two_physical_values` gives
the unrestricted and supported two-preset optima of 1/3. `two_relaxed_exact`
gives the relaxed optimum of 1/4 and `three_supported_exact` gives zero
with three supported presets. `exceptional_prices` identifies the two slope
gaps among all positive prices. All five statements use the diagonal
matrices and the full space of real rank-one projectors from the manuscript.

`DictionaryStats.lean` checks the displayed timings for ten dictionary
comparisons, their recorded stopping decisions, the verified-upper minus
global-lower gap for each success, and the median timings and nine paired
loss comparisons in the specialized mirror experiment. `Diagnostics.lean`
compares the recorded numerical values from the structural, SDP, rotation
and stress screens using their exact binary64 rational values.

`PrimitiveTests.all_scalars` checks all 600 scalar outputs of the v9
interval-arithmetic test against exact real operations. The three
`run*_entries` theorems check the 87 output bounds against all entries of
the exact matrix products. The checker reads the captured binary64 words.
To run the original NumPy/mpmath experiment again and compare every word,
run `python export_primitive_tests.py --capture --check` from this directory
with the numerical dependencies from the release environment. The captured
trace includes the 18 branch and polar-objective checks.

`PrimitiveSite0.lean` through `PrimitiveSite17.lean` use the captured
matrices, basis entries, prices and output bounds from those 18 comparisons.
Each `branch_enclosure` brackets the sum of the smallest eigenvalues at
that rank plus the price times the site overhead. Each `saved_enclosure`
brackets the exact saved-span objective. `polar_enclosure` gives the same
bracket for any orthonormal basis of that span. These proofs compare the
reported intervals with the real spectral quantities directly.

`PathTriMenu.minimax` verifies the 1,024-row tridiagonal run. The CSR
and tridiagonal archives have byte-identical problem arrays and segment
partitions. `PathTriBases.lean` uses the tridiagonal run's own basis entries.
`export_path_tri.py --check` verifies the shared arrays and regenerates
the new projector and minimax proof sources.

| Claim | Checked statement | Remaining connection to the manuscript |
|---|---|---|
| Model separation | `Separation.lean` and `SpectralMenus.lean` prove the common envelope on the whole interval, the two optimal one-menu regrets, and the restriction to supported presets. Every scalar weight is realized by a real unit column. | The example is written in coordinates for rank one. |
| Convex relaxation | `optimal_mix` (in namespace `SpectralMenus`) constructs a two-preset convex mixture, proves its endpoint value equals the maximum chord gap, and proves optimality over finite convex mixtures. | The source defines convexification by closure under binary convex combinations. |
| Factor two and sharpness | `Menus.lean` proves a supported replacement for every feasible relaxed menu at twice the tolerance. `Sharpness.lean` gives the exact one-preset formula for all real κ > 2. | Values.factor_two and Values.nested prove the complete chain for infima of feasible tolerances. Sharpness.lean proves the relaxed and supported one-preset optima, both sharp limiting ratios, and realization of every intermediate regret in (1/2, 1). |
| Exactness | `Exactness.lean` proves the equivalence for every subinterval of the chosen domain. `Menus.lean` proves supported same-tolerance replacement for every budget. | SpectralFamily.lean constructs the compact projector family from arbitrary finite matrices and verifies its effective envelope equals the minimum over all preset/site pairs at each nonnegative price. |
| Repair | `AlgebraicRegularity.physical_repair` proves the minimax and least-budget bounds for an arbitrary finite family of real symmetric matrices, with q equal to the size of the actual exceptional set. `Values.menu_power_law` transfers the conditional leading power law. | The companion supplies an alternative algebraic proof of spectral finiteness. `Pencils.finite_gaps_of_analytic_eigenvalues` also verifies the manuscript's analytic argument given Rellich eigenvalue labelings. |
| Spectral endpoint construction | `PhysicalEndpoint.fixed_site_endpoint` proves the attained scalar maximum and minimizing projector for every real symmetric site. `free_site_endpoint` proves equality to the minimum over sites. `TraceInterval.face_interval` supplies all intermediate tied-face costs, retaining shared coordinates during rotation. | `physical_active_union` identifies the physical slope set at each positive price with the union of the active sites' one-sided derivative intervals. These are exact-arithmetic results. Verifying the finite-precision implementations requires additional numerical proofs. |
| Greedy covering | `Greedy.minimax_greedy` proves the equivalence between the attained minimax value and reaching the terminal price in K greedy steps. `maximum`, `monotone_on` and `reach_endpoint_formula` identify the attained farthest endpoint with the manuscript's endpoint-error formula. | The theorem applies to the compact spectral family for every nonnegative tolerance and K greater than zero, including zero tolerance. |
| Certificate principle | `Certificates.lean` proves the continuous upper bound from segment endpoints, weak-dual exclusion, and the witness packing obstruction for K presets and K+1 prices. | An instance must supply valid spectral bounds at the endpoint and witness prices. |

## Algebraic proof of spectral finiteness

Each eigenvalue of an affine pencil satisfies its monic characteristic polynomial with price-polynomial coefficients. Integral elements form a ring, so each fixed sum of eigenvalues plus its site offset satisfies a monic relation as well. The product over all sites and rank-sized subsets vanishes at the physical optimal value for every nonnegative price, including prices where the minimizing site changes. See `AlgebraicCurve.physical_relation`.

Over the field of rational functions in price, take a squarefree polynomial with the same roots. Clearing denominators in its power-divisibility identity and its Bézout identity with its value derivative yields two nonzero price polynomials. Away from their zeros, the reduced relation vanishes on the curve locally and its value derivative is nonzero. Differentiating the relation from each side forces the two one-sided slopes to agree. Compactness and affine optimality identify these slopes with the minimum and maximum active slopes. Every gap is therefore among the finitely many exceptional polynomial roots. See `AlgebraicRegularity.finite_gaps_of_relation` and `physical_gaps_finite`. The argument establishes finiteness and gives no practical bound for the degrees of these polynomials.

## Numerical evidence

`GridMenu.minimax` proves that the optimal two-preset regret for the 128-row, two-site grid at seed 6400 lies strictly above 6190662047008371 / 36028797018963968 and at or below 6191022334978561 / 36028797018963968. Both estimates cover the full real price interval [0, 2]. The proof identifies the spans of the two archived bases and rules out every competing rank-two menu at the lower tolerance. The dense and banded verification rows share the same input digest. The Lean upper bound meets the tighter dense endpoint and also implies the reported banded bracket.

The eight `DenseRay` modules cover every one-site, 8-by-8, rank-one archive in the two dense confirmation studies (seeds 5100, 5101, 5400, 5401 with budgets two and four). For each archive, `archived_span` identifies the saved directions, `saved_upper` covers all real prices in the interval, `every_menu_lower` rules out all competing menus at the lower tolerance, and `minimax` encloses the attained optimum. The source calls the per-preset span theorems `archived_span0`, `archived_span1` and so on. The proofs check rational Rayleigh quotients and integer residuals for proposed Cholesky factors. These eight rows and the eight two-dimensional control rows are disjoint.

`TraceDual.lower` lower-bounds the rank-r trace using a shifted difference of two Gram matrices and a verified residual row norm. `IntegerDual.lower` reduces the required residual and negative-factor trace checks to integer arithmetic. `PolarNuclear.polar_nuclear` proves the appendix's nuclear-norm identity for the polar projector and its rank-scaled upper bound. `RoundedOps.word_enclosure` checks integer midpoint inequalities for finite binary64 addition, subtraction, multiplication and division and uses the reported adjacent output words to enclose the exact result. The theorem includes subnormals, requires finite neighbours and excludes division by zero through the positive-denominator test.

`Mirror.lean` proves upper coverage over the whole price interval by the saved two presets and a strict lower obstruction for **every** two-ray menu of the saved two-dimensional mirror problem. The proof uses exact binary64 input values translated to rational literals, normalized Rayleigh quotients, and determinant inequalities over the reals. The three witness prices are sufficient for the lower obstruction. The rank-one cost is invariant to rescaling of each nonzero vector. The input archive digest and deterministic export can be checked with `python export_mirror.py --check`. The Lean kernel receives the generated constants. The small NPZ reader and the hashing step are outside the kernel.

`Recorded.lean` separately checks 76 rows from the six current certificate summaries, including segment continuity, witness order, the site bounds recorded for the witness pairs, and numerical widths. Repeated controls can occur. These comparisons take the saved endpoint enclosures as input.

`MirrorOne`, `MirrorFour` and `CollisionOne` give continuous upper bounds for the saved rays and strict obstructions for every competing ray menu of the same size. Together with `Mirror` these cover all four distinct two-dimensional dense controls. The four archives occur in eight of the 54 dense certificate rows. The exporter checks archive digests and exact agreement of each repeated control's bounds, segments and witnesses.

`Binary64` decodes finite little-endian binary64 words, proves the ordering of signed magnitudes across exponent and subnormal boundaries, and proves outward enclosure for interior finite round-to-nearest results. `MirrorBytes` checks all stored matrix entries, site overheads, basis coordinates, segment endpoints, the price limit and rank against the uncompressed array bytes for the two-preset mirror input. Archive extraction and hashing run in Python. Runtime library conformance remains a separate obligation. The bit layout follows the [Oracle Numerical Computation Guide](https://docs.oracle.com/cd/E77782_01/html/E77791/z4000ac019878.html).

`Inertia.lean` turns strict eigenvalue counts into bounds for the minimum trace over rank-r projectors. `LDL.lean` proves the inertia computation under nonzero pivots, preservation of the matrix bandwidth, and soundness of tridiagonal pivot intervals. `SturmCheck.lean` proves a fraction-free integer determinant checker. `PivotBox.lean` proves a second tridiagonal checker using sign-resolved integer enclosures for each scaled pivot. Both identify the returned count with the number of eigenvalues below the specified real threshold.

`BasisEnclosure.lean` bounds the change in trace under polar normalization using certified row sums of the Gram defect and the input matrix. `GramProjector.lean` also gives an exact rank-two trace formula using the inverse Gram matrix. `DenseBounds.lean` establishes ordered eigenvalue and minimum-trace bounds given a sorted candidate spectrum and certified residuals. Each theorem states its numerical preconditions. Checking those preconditions on every archived input and verifying the floating-point, Decimal, NumPy and SciPy implementations remain open tasks.

The archived dense verifier uses the ascending order of the eigenvalues returned by `numpy.linalg.eigh` when summing the first entries. A permuted exact eigensystem can have zero congruence residual. The working verifier explicitly checks the order, rank, symmetry, finite inputs, basis validity, witness prices and price partition. The v9 archive also used Python assertions for several certificate preconditions. For example, its partition check could disappear under `python -O`. The current regression tests exercise acceptance and rejection with both interpreter settings.

`PathMenu.saved_menu_upper` proves that the two recorded rank-two subspaces of the 1,024-row path instance (seed 6300, two sites) achieve regret at most 4610641233350081 / 72057594037927936 over every real price in [0, 2]. `PathMenu.every_menu_lower` proves that every pair of admissible subspaces fails somewhere at tolerance 2304960328704851 / 36028797018963968. The upper and lower endpoints are approximately 0.06398550069439236 and 0.06397550069439237. Lean checks the matrix entries, both basis spans, the three witness prices, both sites' dual bounds for each adjacent pair, and the continuous upper bound. The Python exporters decode the digest-pinned archive. `verify.py` compares their output with the Lean data that the kernel checks.

`Timing.lean` recomputes the median-of-three timing ratios from each dense study's binary64 run records. It checks the minimum, median and maximum to three decimal places for Brent (2.810 median), bracket-warmed Brent (1.630), hybrid Brent (1.367), and the plain-bisection ablation (4.220). It checks that each denominator is positive and every comparison favors reuse in its declared nonmirror cells. The exporter checks that every expected cell and control has the three recorded repetitions. Time ratios are reference seconds divided by reuse seconds.

`SparseStats.lean` checks all displayed times and ratios in the 12-cell sparse confirmation table and all seven scaling rows, including the retained MiB figures. It checks the per-size medians (0.259, 0.564, 1.853), the overall median (0.564), the single 1,024-row grid ratio (7.59), the total recorded fallback count, and the rounded maximum loss discrepancy against the independent check records. These are calculations on the archived observations.

`Outward.lean` proves enclosure rules for finite round-to-nearest outputs with distinct finite neighbours, arithmetic on intervals, dot products and row sums. `BandEnclosure.lean` follows the active lower band through every elimination step. `BandCheck.checked_count` proves that a history of signed integer bounds passing the corner tests gives the strict eigenvalue count of the real matrix at the stated threshold. Its hypotheses specify the input scaling, the entries carried forward, the checked updates and the resolved pivot signs.

## Dense certificate precision

`Dense16R4S3Seed5100K2Menu.minimax` places the optimal loss for the
archived three-site, rank-four example strictly above
7518425099564147 / 36028797018963968 and at most
7518785387534337 / 36028797018963968. The upper bound uses the two
saved basis spans, and the lower bound quantifies over every pair of
real rank-four projectors. `ExactFrame.lean` verifies the Gram inverse
and compressed traces. `MultiCertificate.lean` connects the exact site
bounds to coverage throughout the price interval.

All ten dimension-16 rank-four menus, all ten dimension-32 rank-eight
menus, all ten dimension-64 rank-four menus, and all eight dimension-64
rank-sixteen menus passed the kernel replay. Each proof gives
a lower obstruction for every competing menu and an upper bound for the
saved basis spans throughout the price interval. Together with the
eight dimension-eight rows and eight two-dimensional control rows, these
cover all 54 dense certificate records. The versioned
`multisite_audits.json` records input and proof-source digests for the
37 streaming replays alongside the dimension-16 case included in the
default Lake targets. To rebuild an individual proof from its NPZ, run
`python replay_dense.py --archive n32_r8_s6_seed5100_K2_reused.npz`.
`python replay_dense.py --dimension 16` replays all ten dimension-16 cases.
Omitting the selector requests every multisite dense case.

For the 4,096-row path, `LongPathCSRMenu.minimax` and
`LongPathTriMenu.minimax` certify the two archives using common spectral
counts and each archive's own saved basis entries. For the 128-row,
rank-two grid with seed 6401, `BGrid128R2Seed6401Menu.minimax` uses a
signed band factorization with an exact residual bound on every row.
`ResidualInertia.residual_lower` connects that bound to the number of
eigenvalues below each threshold. The saved and witness subspaces use
exact Gram inverses. Frozen numerical proposals are checked during the
replay. Only generating fresh proposals requires NumPy and SciPy.

Twelve additional grid archives have complete minimax replays. They cover
both rank-eight seeds at 128 rows, both ranks and both seeds at 256 and
512 rows, and the rank-two scaling grids at 1,024 and 4,096 rows.
For each, the final audit checks the exact endpoints read from each
available verifier record. The archived input and regenerated proof-source
digests appear in `grid_audits.json`. Run
`python replay_grid.py grid_n512_r2_s2_seed6401_sparse.npz` to reproduce
one of these audits. The 14 verified grids cover all 18 grid records because
four matrices have both sparse and banded verifier records. With the four
path records and 54 dense records, this covers all 76 archived menu bounds.

`WordCertificate.minimax_of_reductions` proves the final comparison for
arbitrary positive menu and site counts. The working verifier takes the
larger of the two endpoint upper bounds at each site, the smallest such
bound across sites, and the largest bound across segments. For each witness
pair it takes the smallest site lower bound. The theorem derives the
continuous minimax bracket from these reductions, a validated layout, and
sound per-site endpoint and witness calculations. The proof recovers a
suitable site for each segment even when several sites tie.
`export_menu_reductions.py --check` checks the loop bodies and regenerates
the four reduction operators from the Python source for comparison with
`VerifierReductions.lean`. This source check assumes the standard Python
min/max semantics on finite floats.

`WordCertificate.physical_minimax` connects those reductions to the physical
subspaces. It takes the returned objective and adaptive intervals at segment
endpoints, spectral enclosures at witness prices, and successful interval
operations. It derives the coverage and exclusion conditions for every menu.
`VerifierMenu.physical_optimum` proves that taking the two endpoint minima
across site boxes encloses the adaptive physical value from the sites'
ordered eigenvalue sums. These results apply for arbitrary permitted rank,
budget and site count; local interval soundness remains an explicit premise.

`SoftwareRound.rounded` proves the executable integer binary search
returns a finite nearest-even result when both adjacent finite values
exist in its supported interval. `RoundAgreement.agreement` relates
that result to a host word passing the exact midpoint checks, including
ties and subnormals. `SoftwareInterval.lean` verifies addition, subtraction,
multiplication with four rounded corners, and positive-denominator division.
`SoftwareMatmul.entry_ok` proves the matrix product enclosure for every
successful entry of the executable model. The host Python/NumPy program,
its array semantics and its compilation remain separate proof obligations.
`VerifierExpressions.lean` contains seven expressions extracted from the
Python source. They include the pencil, the two error radii, and the
site-minus-chord test. `SoftwareRowNorm.normUpper_ok` checks the rounded
row sums. `DenseArithmetic.branch` derives an enclosure of the ordered
rank-r eigenvalue sum from those arithmetic checks, the proposed Gram
and congruence residual enclosures, and the adjacent eigenvalue-order test.
`DenseExecution.site` derives both matrix enclosures from the word-level
pencil, matrix products and subtractions. `saved` identifies one projector
for the archived basis across sites and prices, and `objective` proves
the objective interval for that projector from the rounded trace and norm
calculations. These results assume successful operations in the finite
binary64 interpreter and the manuscript's symmetry and rank conditions.

The archived v9 verifier relied on the eigensolver to return sorted
eigenvalues. Reversing both exact eigenpairs for a two-dimensional pencil
with eigenvalues −1 and 0 made that verifier accept an interval around
0 for the rank-one minimum. The companion checks the order directly.
`python check_verifier_order.py` exercises that rejection and a repeated
eigenvalue. `python export_primitive_tests.py --check-current` compares the
corrected implementation with the original captured words.
The banded and tridiagonal verifiers also require one finite proposal per
requested eigenvalue index. The same regression test supplies a truncated
proposal list and checks rejection in both implementations.
`WordBand.count` and `WordSturm.count` derive strict eigenvalue counts
from resolved binary64 pivot traces. `WordSum.enclosure` checks the exact
sum of decoded inputs against the two recorded output words. It applies to
all seven band-verifier reduction controls, of lengths 0 through 4,096.
`IntegerLDL.count` checks the 144 strict eigenvalue counts on 24
recovered integral matrices by exact congruence. The 16 `BandTestSite`
modules prove enclosure of the actual branch minimum and the polar-normalized
objective in the intersection of the applicable output intervals. The
original report retained the banded and dense branch bounds. The
reproducible trace adds objective intervals, path-specific tridiagonal
branch bounds, input matrices, basis entries and summation words.
`replay_control_history.py` captures the live elimination buffers immediately
before every pivot for both the binary64 and 50-digit Decimal implementations.
All 288 shift-and-implementation histories passed kernel replay. The checker
uses the original matrix, the shift, every active update, and the actual pivot
signs. The receipts and input digest are in `control_history_audits.json`.
Run `python replay_control_history.py --capture --check` to reproduce the
inputs, or `python replay_control_history.py --replay` to rebuild the proofs.
`SparseBranch.minimum` composes exact count brackets with the sparse
implementations' two summation orders and the price-dependent offset.
`SparseObjective.banded` connects the packed pencil, the symmetric band
trace, outward row-sum norm and polar correction to the saved projector's
objective. `TriObjective.raw` proves the sequential column and edge
accumulation used by the tridiagonal implementation.

### Replay the working verifiers

`DenseMenuAudit.sound` proves that a dense trace accepted by its finite checker
brackets the physical minimax regret for the declared rank and menu budget.
It checks each site's pencil, ordered eigenvalue proposals, interval matrix
products, and saved projector. It also checks the endpoint and witness-pair
reductions against the shared price layout. The first accepted frame supplies
the projector required for the feasible set to be nonempty.

Run a complete dense replay from this directory with
`python replay_dense_execution.py certificates_v2 mirror_K2_reused.npz`.
The driver checks the archive digest, records the working Python verifier's
intermediate words, compares the ordinary and instrumented returns, and
generates a Lean theorem about the archived model. The optional `--screen`
flag runs the executable checker and an impossible-bound control. The default
command also asks the kernel to prove acceptance and the calculated upper
and pairwise lower returns. The archive loader, trace collection, and runtime
libraries are outside Lean. The independent archive certificates have their
own replay commands below.

Pass `--cache-dir DIRECTORY` to keep the checked site and preset modules.
Shared prices refer to the same checked site call. Each new call is compiled
in a separate process, and the final audit follows the dependencies of all
generated declarations. The replay emits the archive and proof-source hashes.

The working verifier now checks finiteness before the endpoint maximum and
before the lower-bound minimum. With nearly coincident subnormal witness
prices, the interval division can overflow. `check_verifier_order.py`
reproduces that case and checks that the verifier rejects it.

`TriBranchAudit.sound` checks a tridiagonal branch directly from the two
stored diagonals of each input matrix, the price, overhead, and pivot words
at both ends of each selected eigenvalue bracket. It proves bounds on the
exact rank-constrained minimum. Run `python check_tridiagonal_branch.py` for
a three-row, rank-two example taken through the working SciPy/NumPy path.
The kernel checks four shift histories. Controls replace a pivot history,
alter the return, and swap the ordered brackets. This example exercises one
branch call. The paper's 1,024- and 4,096-row path menu results have separate
archive certificates.

`export_sturm_loop.py --check` checks the working tridiagonal counter's
source against `VerifierSturm.lean`. For finite input intervals enclosing
the diagonal and off-diagonal entries, `SturmExecution.count` proves that a
successful translated run returns the number of eigenvalues strictly below
the shift. `SturmExecution.branch_runs` connects the return at each end of
an accepted eigenvalue bracket to the last pivot and count of its trace.
The source translation covers the scalar kernels, pivot update, finite and
sign guards, and counting loop. Matrix construction in SciPy and execution
of Python itself remain outside that theorem.

`BandBranchAudit.sound` checks the branch bound from packed matrix entries,
the price and overhead, and the active pivot updates at both ends of every
selected eigenvalue interval. Run `python check_banded_branch.py` to replay a
three-row, rank-two branch at price 0.5. The test uses the four shifts selected
by the binary64 branch, then runs the working Decimal counter at the same
shifts. Lean checks both sets of histories against the input pencil and the
returned interval. The separate Decimal calls exercise its arithmetic
directly. Automatic fallback was unnecessary on this example.

Run `python verify.py --all-archives --live-controls` from this directory
to rebuild the default proofs, rerun the numerical controls, and recompile
all additional dense and grid menu certificates. The two flags can also be
used independently. An individual grid can retain its compiled modules
across interruptions with `replay_grid.py ARCHIVE --cache-dir DIRECTORY`.
The cache is local to the toolchain, proof sources and imported libraries.

`ArchiveShapes.all_shapes` checks dimensions, budgets, and complete
segment partitions for all 76 records.
`WordLayouts.lean` checks each partition directly from the little-endian
price bytes in its NPZ, together with the bounds and witnesses in its JSON
record. `WordCertificate.span` proves that an accepted partition covers
every real price in its domain. `WordCertificate.minimax` combines that
check with endpoint bounds and adjacent-pair exclusions to enclose the
optimal regret.

`PathValue.minimax` combines the witness and coverage proofs with attainment of the minimax optimum. Its conclusion puts the actual optimal two-preset regret of the archived path instance strictly above the lower endpoint and at or below the upper endpoint.

`GridValue.minimum0` and `minimum1` enclose the minimum rank-two trace of each site's pencil at the saved switch price 0.5604772567749023 in the 128-row grid instance (seed 6400). Each enclosure has width 2⁻³⁹. The eight strict eigenvalue counts use the original half-bandwidth-11 matrices and integer elimination histories. The exporter checks the input archive digest and reproduces the proof data. These single-price enclosures are part of the grid menu certificate.

`Reuse.lean` proves exact-arithmetic bounds from saved primal and dual samples. `Crossings.finite_test` reduces a fixed menu's continuous regret test against the adaptive envelope to the domain endpoints and the menu lines' pairwise intersection prices. `BandWork.lean` bounds the number of trailing band updates and sizes the packed storage.

For the exact binary64 endpoints, 32 dense certificate widths exceed the nominal target of 10⁻⁵. The manuscript gives the bound 1.000001 × 10⁻⁵. `Recorded.dense_max_width`, `Recorded.dense_above_target` and `Recorded.dense_width_upper` check these statements.

The measured CPU/GPU runtimes and benchmark ratios are empirical observations. A Lean proof could verify the aggregation of timing records and assumptions about an execution model. A particular wall-clock duration on the original laptop remains a measurement.
