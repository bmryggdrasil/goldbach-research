# Research Milestones & Contribution Layout / 阶段里程碑与扩展规范

## Milestones / 阶段记录

### `2026-12-14` — Wave 11 Literature Expansion & Manuscript Audit Sync (`literature/classic-survey/`)

- Synced **Wave 11** (`+20` audited entries, `+2` pure-stdlib check scripts with `258` real assertions, upstream `goldbach-proofs-resources/goldbach-grh-circle-toolkit@4695525`), bringing [`literature/classic-survey/`](literature/classic-survey/) to **214 audited entries** (`108` classic + `106` frontier) + **4 quarantined entries** + **19 verification scripts**:
  - **10 classic pillars** (`verify_batch_11a.py`, 103 asserts): Hadamard (1896), Selberg (1943), Jutila (1977), Iwaniec (1978), Bombieri–Iwaniec (1986), Heath-Brown (1992), Perelli–Pintz (1993), Friedlander–Iwaniec (1998), Baker–Harman–Pintz (2001), Bettin–Chandee (2018).
  - **4 live-audited 2025–2026 arXiv preprints** + **6 unified & audited entries for Papers A/B/D and Papers I/II/III** (attributed to Mengruan Bai / 白梦阮, `zhuyf58@mail2.sysu.edu.cn`, `verify_batch_11b.py`, 155 asserts).
- Corrected Paper B external-dependency attribution in `README.md` and `VERIFICATION.md` (Lichtman `arXiv:2309.08522` + Iwaniec linear sieve + 4th-moment Kloosterman; Bettin–Chandee is used in Paper III) and added author attribution in `README.md`.

### `2026-12-14` — Curated Literature Knowledge Base Snapshot (`literature/classic-survey/`)

- Added dedicated second-level folder [`literature/classic-survey/`](literature/classic-survey/) archiving the **Waves 1–10** curated Goldbach & analytic number theory literature knowledge base (synced from `goldbach-proofs-resources/goldbach-grh-circle-toolkit@403a441`):
  - **194 audited entries** (`98` classic/monograph pillars + `96` frontier preprints, explicit bounds, and Lean 4 toolkits) with 1:1 L1 JSON shards (`index.d/`) and L2 Chinese structured digests + 8-item pen-and-paper checklists (`digests/`), plus a clickable [`CATALOG.md`](literature/classic-survey/CATALOG.md).
  - **4 quarantined entries** (`rejected.d/`) recording fatal-error or withdrawn preprints to prevent duplicate effort.
  - **17 pure-stdlib Python verification scripts** (`checks/verify_batch_*.py`) and **4 standalone offline CLIs** (`scripts/lit_index.py`, `check_literature.py`, `lit_dedup.py`, `lit_fetch.py`), all tested with exit code `0` and `0` broken relative links.

### `2026-12-14` — Phase 1 Checkpoint v1.0 (`Goldbach_1214`)

- Archived three standalone English drafts (`papers/english/paper-A.pdf`, `paper-B.pdf`, `paper-D.pdf`) covering:
  - **Paper A**: One-sided short intervals of length $0.64\log^2 H$ (with $0.82\log^2 H$ hand-calculation and $0.60\log^2 H$ refinement) and uniform arithmetic progressions under RH / Dirichlet GRH.
  - **Paper B**: Unconditional explicit forcing bounds ($22.3\%$ / $21.4\%$ over $\le 40{,}000$ regions) and double-composite divisor correlations.
  - **Paper D**: Same-scale overlap pruning for parity of shifted primes at roughness $V = \exp(\sqrt{\log H}/(\log\log H)^3)$.
- Archived the 24-page Chinese compiled volume (`papers/chinese/Goldbach_1214.pdf`), individual PDFs (`paper-I/II/III.pdf`), and full XeLaTeX source (`tex/goldbach-1214/`).
- Archived Lean 4.36.0 finite lemmas (`verification/lean/RoughOverlap.lean`, `MixedRowTransfer.lean`) and Python exact rational certificate (`verification/python/check_constants.py`).
- Preserved all 12 supporting working notes verbatim in `notes/2026-12-14/supporting/`.

---

## Conventions for Future Updates / 后续扩展规范

When adding new milestones to this repository:

1. **Compiled manuscripts**: Add new PDFs to `papers/english/` or `papers/chinese/` (or versioned tags via Git releases rather than duplicating old PDFs across folders).
2. **LaTeX sources**: Place each self-contained paper or volume source in its own subdirectory under `tex/<slug>/`.
3. **Verification artifacts**:
   - Add new Lean modules under `verification/lean/` (if expanding into a full Lake project later, promote `lakefile.toml` + `lean-toolchain` to the repo root or `verification/lean/`).
   - Add self-contained rational/numeric certificate scripts under `verification/python/` with recorded logs.
4. **Working notes**: Archive dated research notes under `notes/YYYY-MM-DD/` so historical records never overwrite active manuscripts.
5. **Curated literature & reference surveys**: Store self-contained literature libraries and audit summaries in dedicated second-level directories under `literature/<slug>/` (e.g., `literature/classic-survey/`), keeping third-party copyrighted PDFs out of Git.
6. **Audit discipline**: Update `VERIFICATION.md` and regenerate `SHA256SUMS.txt` on every milestone commit, keeping machine-checked statements strictly separated from paper analytic claims.
