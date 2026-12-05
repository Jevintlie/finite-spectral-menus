# Finite Menus of Spectral Subspaces

**Realizability and the Cost of Convexification**  
Jevint Felixciano, Independent researcher

A designer chooses a fixed menu of rank-$r$ subspaces before learning a resource price. The paper characterizes when convexification preserves optimal one-preset regret on every price subinterval. It also shows how to certify a saved menu over the full interval and bound the improvement possible with any menu of the same size. Section 2 works through a two-preset certificate. The Lean companion checks the common-basis gap bound and a counterexample with site-dependent rewards.

- [Manuscript (PDF)](algorithmic_extension/manuscript/main.pdf) and [LaTeX source](algorithmic_extension/manuscript/main.tex)
- [Lean proofs and verification instructions](formal/README.md)
- [Numerical evidence](algorithmic_extension/results) and [reproduction instructions](algorithmic_extension/REPRODUCIBILITY.md)
- [Versioned release](https://github.com/Jevintlie/finite-spectral-menus/releases/tag/v1.1.0) and [license terms](LICENSE.md)

To rebuild the manuscript, run `python algorithmic_extension/manuscript/build.py` with pdfLaTeX and BibTeX installed. To verify the distributed files, run `python algorithmic_extension/verify_distribution.py`. The Lean proof guide gives the pinned dependencies, the core theorem targets, and the default audit. The experiments use synthetic inputs. The scope of verification for the mathematical statements, numerical certificates, and implementation is documented in the proof guide.
