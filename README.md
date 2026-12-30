# Mixed extremal shapes near complete Johnson families

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-mixed-shapes/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-mixed-shapes/releases/download/v1.1.0/Mixed-Extremal-Shapes-Near-Complete-Johnson-Families.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-mixed-shapes/blob/v1.1.0/Mixed-Extremal-Shapes-Near-Complete-Johnson-Families.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-mixed-shapes/blob/v1.1.0/Mixed-Extremal-Shapes-Near-Complete-Johnson-Families.bib) · [Download all files](https://github.com/Kohze/kleitman-west-mixed-shapes/releases/download/v1.1.0/Mixed-Extremal-Shapes-Near-Complete-Johnson-Families-source.zip)

Above a binomial size in fixed rank at least five, we identify intervals where a mixed diagram beats both the best pure exterior link and all extensions through one inner element. We compute the asymptotic second-order value through the square root scale in the number of cells, including limited availability of exterior letters.

The argument uses fixed-rank asymptotics and the companion papers on exact nesting and exterior estimates. The finite comparison concerns two specified classes of diagram fillings. It does not certify the unrestricted finite optimum.

## Changes in v1.1.0

Establishes feasibility of the predecessor rectangle before using the diagram ideal property and specifies the shifting convention. [Previous edition](https://github.com/Kohze/kleitman-west-mixed-shapes/releases/tag/v1.0.0).

## Formal checks

The checks cover cell identities, packing, the limiting optimization and selected margins. The asymptotic arguments and full statements remain written proofs.

[Hooks.lean](https://github.com/Kohze/kleitman-west-mixed-shapes/blob/v1.1.0/lean/Hooks.lean) (16)

The [Lean log](https://github.com/Kohze/kleitman-west-mixed-shapes/blob/v1.1.0/evidence/lean.txt) records 16 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The numerical checks use only the standard library.

```text
python -B checks/hooks.py
```

The program counts actual edges in 960 small diagrams and compares balanced diagrams with upper bounds on two specified axis fillings in 25 integer examples.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error Mixed-Extremal-Shapes-Near-Complete-Johnson-Families.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
