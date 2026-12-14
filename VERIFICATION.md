# Verification & Dependency Scope / 核验与依赖边界

This file states strictly **what is machine-checked**, **what is checked by exact rational arithmetic**, **what rests on paper analytic derivations**, and **what external results are assumed**.

> **Headline caveat:** The binary Goldbach conjecture is **not** proved in this repository. None of the analytic error terms, sieve bounds, spectral estimates, or zero-sum bounds have end-to-end Lean formalizations here.

---

## 1. Machine-Checked Lean 4 Propositions (Finite Only)

Checked locally with **Lean 4.36.0** (`x86_64-w64-windows-gnu`, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`) and Mathlib. Full hashes and `#print axioms` output are recorded in [`verification/lean/lean-log.txt`](verification/lean/lean-log.txt).

| File | SHA-256 | Propositions Checked | Axioms Reported |
|---|---|---|---|
| [`verification/lean/RoughOverlap.lean`](verification/lean/RoughOverlap.lean) | `a4d9ddabeede2a202e5647e03821030d14f45a438b3f2b9454c9453996fabc5d` | `select`, `both`, `ownWeight`, `momentRatio`, `mass`, `branch` (6) | `[propext, Classical.choice, Quot.sound]` |
| [`verification/lean/MixedRowTransfer.lean`](verification/lean/MixedRowTransfer.lean) | `ec510619bcc81a304051440d537ea2a8b231753c2a7bea286605283d1045da01` | `magnitude`, `mixed`, `weighted`, `constants` (4) | `[propext, Classical.choice, Quot.sound]` |

**What these files do NOT verify:** They formalize finite algebraic transfers, row inequalities, and rational constant arithmetic only. They do **not** verify any analytic distribution theorem, short-interval frequency bound, or pointwise Goldbach lower bound.

---

## 2. Exact Rational Python Certificates (Finite Arithmetic Only)

[`verification/python/check_constants.py`](verification/python/check_constants.py) uses only Python 3's standard library (`fractions.Fraction`, `itertools`, `math`) with zero floating-point rounding in assertions. Recorded output is in [`verification/python/constants-log.txt`](verification/python/constants-log.txt):

- **Paper I constants:** rational upper bound on $e^{-\gamma}$ via trapezoid rule + Taylor series; mass $98/9075 > 0.01079$; branch margin $> 0.0006563$; one-sided target margin assuming $E_+/A \le 0.00058$.
- **Paper II constants:** rounded layer sum $488917/500000 < 0.9779$; forced overlap $8369/5000000$; forced signed product $8369/10000000$; smoothing fee and polynomial bounds.
- **Papers I–II finite row tests:** 10,985 exhaustive finite sign/row combinations.
- **Paper III support spacing:** exact rational minimum exponent gap $1/1000 > 0.0003$ around $\beta = 0.514$ across tested centers.

Run locally via:

```bash
python verification/python/check_constants.py
```

### Curated Literature Audit Scripts (`literature/classic-survey/`)

[`literature/classic-survey/`](literature/classic-survey/) includes **19** standalone Python 3 standard-library check scripts (`checks/verify_batch_*.py`, zero network/third-party dependencies) backing the pen-and-paper audit records across Waves 1–11 (including independent rational re-verification of Papers A/B/D and I–III in `verify_batch_11b.py`), together with the offline consistency gate:

```bash
python literature/classic-survey/scripts/check_literature.py
```

All 19 verification scripts and `check_literature.py` exited `0` on the `2026-12-14` snapshot. These scripts validate specific algebraic identities, jump-point scans, explicit-constant comparisons, and published-errata counterexamples cited in the literature digests; they do **not** establish the binary Goldbach conjecture.

---

## 3. Paper Analytic Derivations & External Inputs

All analytic arguments in [`papers/`](papers/) and [`notes/2026-12-14/supporting/`](notes/2026-12-14/supporting/) are pen-and-paper derivations awaiting independent peer review. Their external analytic dependencies are strictly stratified by manuscript:

| Manuscript | External Analytic Inputs | Quantifier Scope |
|---|---|---|
| **Paper B** (`paper-B.pdf`) | **Unconditional:** Bombieri–Vinogradov, Iwaniec linear sieve, Lichtman ([arXiv:2309.08522](https://arxiv.org/abs/2309.08522)) Prop. 5.2, self-contained 4th-moment Kloosterman bound, prime number theorem *(Bettin–Chandee is used in Paper III, not Paper B)* | Pointwise forcing at each sufficiently large even $H$ (does not rule out anomalies) |
| **Paper A** (`paper-A.pdf`) | RH for $\zeta(s)$ (ordinary intervals) / Dirichlet GRH (progressions) + classical BV; optional stronger prime-difference input for $0.60\log^2 H$ | Every sufficiently large even $H$, open intervals $(H, H + c\log^2 H)$ and $(H - c\log^2 H, H)$ (**excluding $H$ itself**) |
| **Paper D** (`paper-D.pdf`) | Dirichlet zero-free half-plane $\operatorname{Re} s > 1/2$ (cf. [Sutherland verification record](https://math.mit.edu/~drew/grh/#what-was-verified)) + operator moment arguments adapted from [Hughes, arXiv:2612.15815](https://arxiv.org/abs/2612.15815) (moving-residue & same-scale extensions are pen-and-paper) | Pointwise sparse composite layer at roughness $V = \exp(\sqrt{\log H}/(\log\log H)^3)$ |
| **Papers I, II, III** (`Goldbach_1214.pdf`) | Classical BV, Bettin–Chandee, and (where explicitly noted in Papers I–III and `scope.tex`) the Dirichlet zero-free input; see [`tex/goldbach-1214/scope.tex`](tex/goldbach-1214/scope.tex) for exact input-by-input tracking | Paper I: almost all centers in short segments; Paper II: conditional multi-scale necessity at fixed $H$; Paper III: testing specific reweighting families |

---

## 4. Integrity Manifests

- [`SHA256SUMS.txt`](SHA256SUMS.txt): SHA-256 hashes of all archived PDFs, TeX sources, Lean/Python verification files, and supporting notes in this repository layout.
- [`notes/2026-12-14/SHA256SUMS.orig.txt`](notes/2026-12-14/SHA256SUMS.orig.txt): verbatim original manifest from the `Goldbach_1214` snapshot before repository reorganization.
