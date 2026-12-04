# Finite Menus of Spectral Subspaces

**Realizability and the Cost of Convexification**  
Jevint Felixciano, Independent researcher

A designer stores a fixed number of measurement subspaces before observing a resource price. The operator can then choose the cheapest stored entry at that price. The paper characterizes when the adaptive cost curve determines the best achievable menu and bounds the number of additional presets needed when optimal slopes are missing.

- [Manuscript (PDF)](algorithmic_extension/manuscript/main.pdf) and [LaTeX source](algorithmic_extension/manuscript/main.tex)
- [Lean proofs and verification instructions](formal/README.md)
- [Numerical evidence](algorithmic_extension/results) and [reproduction instructions](algorithmic_extension/REPRODUCIBILITY.md)
- [Versioned release](https://github.com/Jevintlie/finite-spectral-menus/releases/tag/v1.0.0) and [license terms](LICENSE.md)

To rebuild the manuscript, run `python algorithmic_extension/manuscript/build.py` with pdfLaTeX and BibTeX installed. To verify the distributed files, run `python algorithmic_extension/verify_distribution.py`. The Lean proof guide gives the pinned dependencies, the core theorem targets, and the default audit. The experiments use synthetic inputs. The scope of verification for the mathematical statements, numerical certificates, and implementation is documented in the proof guide.
