# Finite Menus of Spectral Subspaces

*Realizability and the Cost of Convexification* · Jevint Felixciano

Suppose you can approve two measurement subspaces today. Tomorrow you learn the resource price and choose whichever of the two is cheaper. **How much do you lose by having to choose the pair in advance? Could a different pair do better?**

[Read the paper (PDF)](algorithmic_extension/manuscript/main.pdf) · [Cite the Zenodo preprint](https://doi.org/10.5281/zenodo.24867283) · [Explore the Lean proofs](formal/README.md) · [Download release v1.1.1](https://github.com/Jevintlie/finite-spectral-menus/releases/tag/v1.1.1)

## Why the best cost curve leaves something out

Imagine knowing the best achievable cost at **every** price. Two systems can have exactly that same curve and still require different compromises when you commit to a single preset. In the paper's smallest example, the best one-preset menu has worst-case regret **1/2** in one system and **3/4** in the other. The missing information is which cost lines correspond to actual subspaces. [Matrix example and proof](formal/PaperSeparation.lean)

The paper identifies exactly when allowing convex combinations of those lines preserves optimal one-preset regret on every price subinterval. At each interior price, the slopes of the presets optimal there must fill the interval between the extreme optimal slopes. This always holds at a single site. Across sites, missing slopes can make the realizable optimum approach twice the relaxed one. [Structural results](algorithmic_extension/manuscript/structural_theory.tex)

## What a certificate buys you

On a synthetic 128-dimensional grid, the saved menu has two rank-two presets. Regret measures the extra cost relative to choosing a fresh subspace at each price.

| What we can guarantee | Worst-case regret over the full price interval |
| --- | ---: |
| The saved pair stays below this ceiling | ≤ 0.17183539 |
| Every possible pair exceeds this floor | > 0.17182538 |

Even a perfect search could improve the saved pair by **less than 0.00001001 regret units**. Its worst-case regret is within **0.006% of the two-preset optimum**. The upper bound comes from covering the price interval with two segments. The lower bound comes from three witness prices that no pair can cover at the lower tolerance. [Archived certificate, first record](algorithmic_extension/results/banded_certificates_v2/summary.json) · [Lean proof for this pair](formal/GridMenu.lean)

## Where the computation helped

- **Solver time.** The menu solver using cached slope bisection achieved a median **1.37× speedup** over hybrid Brent across 20 synthetic dense benchmark configurations. Specialized formulas were faster on the two-dimensional example. [Benchmark results](algorithmic_extension/manuscript/asset_checks.json)
- **Verification at scale.** All 14 archived sparse grid menus have certified absolute optimality gaps below **1.01 × 10⁻⁵**, through dimension 4096. These bounds apply to the archived inputs. [Grid certificates](algorithmic_extension/results/banded_certificates_v2/summary.json) · [What Lean checks](formal/README.md)

## Reproduce the work

From the repository root, check the downloaded files against the release manifest before rebuilding the PDF.

```sh
python algorithmic_extension/verify_distribution.py
```

To build the [LaTeX manuscript](algorithmic_extension/manuscript/main.tex), install pdfLaTeX and BibTeX, then run `python algorithmic_extension/manuscript/build.py`. The [proof guide](formal/README.md) documents the pinned Lean toolchain and individual theorem targets. The [experiment guide](algorithmic_extension/REPRODUCIBILITY.md) gives the numerical protocols and replay commands.

[Citation metadata](CITATION.cff) · [License terms](LICENSE.md)
