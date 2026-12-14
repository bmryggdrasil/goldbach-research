# Goldbach Conjecture Research Archive / 哥德巴赫猜想研究仓库

> **Author / 作者**：Mengruan Bai（白梦阮）· Contact: `zhuyf58@mail2.sysu.edu.cn`
>
> **Status / 研究状态**：Ongoing research archive (Phase 1 milestone snapshot, **2026-12-14**). **The binary Goldbach conjecture remains open.** None of the manuscripts in this repository claim a complete pointwise proof for all sufficiently large even integers $H \ge H_0$. Every manuscript explicitly separates machine-checked finite identities, exact rational arithmetic certificates, paper analytic derivations, and external inputs. See [`VERIFICATION.md`](VERIFICATION.md) for the exact scope of what is verified and what remains open.

本仓库用于系统归档与持续推进二元哥德巴赫猜想（聚焦中央区间 $I_H = (H/3, 2H/3)$ 内的素数对问题）的阶段性论文、LaTeX 源码、精确有理数证书、Lean 4 有限命题核验及工作笔记。

---

## Repository Architecture / 仓库架构

```text
goldbach-research/
├── README.md                    # 仓库总览、论文目录与复现指南
├── VERIFICATION.md              # 严格核验边界：Lean / Python / 纸笔解析 / 外部依赖清单
├── MILESTONES.md                # 阶段里程碑记录与后续目录扩展规范
├── SHA256SUMS.txt               # 当前仓库全部归档文件的 SHA-256 校验清单
├── papers/                      # 编译后的阶段性论文 PDF
│   ├── english/                 # 英文独立初稿（Paper A / B / D，2026-12-13）
│   └── chinese/                 # 中文合订本及分篇（Goldbach_1214 / Paper I–III，2026-12-14）
├── tex/                         # 可复现的 LaTeX 源码（按卷/篇子目录组织）
│   └── goldbach-1214/           # Goldbach_1214.pdf 及 paper-I/II/III.pdf 源码
├── verification/                # 机械核验与精确计算证书
│   ├── lean/                    # Lean 4.36.0 有限命题源码与核验日志
│   └── python/                  # 纯标准库有理数常数证书与运行日志
├── literature/                  # 哥德巴赫猜想与解析数论文献综述及核查知识库
│   └── classic-survey/          # Waves 1–11 精选文献库（214 篇核查摘要 + 4 篇排雷 + 19 份验算脚本 + 离线 CLI）
└── notes/                       # 按日期归档的工作底稿、审计笔记与原始清单
    └── 2026-12-14/
        ├── README.orig.md       # 2026-12-14 打包版原始说明
        ├── SHA256SUMS.orig.txt  # 2026-12-14 原始目录哈希清单
        └── supporting/          # 12 份支撑性中文研究底稿（原样保留）
```

---

## Manuscripts / 阶段性论文目录

### 1. English Research Drafts (2026-12-13) / 英文独立稿

| ID | Title & Scope / 标题与范围 | Pages | External Analytic Inputs / 外部依赖 | File |
|---|---|---|---|---|
| **Paper A** | *Goldbach numbers in one-sided short intervals and arithmetic progressions under GRH: From $0.82\log^2 H$ to $0.64\log^2 H$* (with a $0.60\log^2 H$ refinement) | 19 | RH (ordinary intervals); Dirichlet GRH (uniform progressions); classical BV | [`papers/english/paper-A.pdf`](papers/english/paper-A.pdf) |
| **Paper B** | *Unconditional explicit forcing bounds and double-composite divisor correlations for Goldbach complements* (22.3% / 21.4% forcing over $\le 40{,}000$ explicit regions) | 27 | **Unconditional** (BV, Iwaniec linear sieve, Lichtman [`arXiv:2309.08522`](https://arxiv.org/abs/2309.08522), 4th-moment Kloosterman; no RH/GRH) | [`papers/english/paper-B.pdf`](papers/english/paper-B.pdf) |
| **Paper D** | *Parity of shifted primes at roughness $\exp(\sqrt{\log H}/(\log\log H)^3)$ via same-scale overlap pruning* | 31 | Dirichlet GRH (`Re s > 1/2`), operator moment framework ([arXiv:2612.15815](https://arxiv.org/abs/2612.15815)), classical BV | [`papers/english/paper-D.pdf`](papers/english/paper-D.pdf) |

*(Note: In the original local bundle, `prior/Goldbach_intervals_A.pdf`, `prior/paper_B.pdf`, and `prior/paper_D.pdf` were byte-identical copies of `paper-A.pdf`, `paper-B.pdf`, and `paper-D.pdf` and have been deduplicated here.)*

### 2. Chinese Compiled Volume & Papers I–III (2026-12-14) / 中文论文集

- **24 页合订本（含封面索引、三篇正文及量词/文献对照附录）**：[`papers/chinese/Goldbach_1214.pdf`](papers/chinese/Goldbach_1214.pdf)

| 篇目 | 标题 | 合订本页码 | 核心结论范围 | 优先复核点 | PDF |
|---|---|---|---|---|---|
| **Paper I** | 同一余商上的奇偶交叠与短区间均分 | 2–10 | 对短段中几乎所有中心，原标记权下两种奇偶有共同下界（$\ge 1.079\%$）；推出素数对另需单侧误差与反射分支 | 式 (I.8) 小弧、(I.10) 素数相位、(I.11) 低频移线、§7 截断漏量 | [`paper-I.pdf`](papers/chinese/paper-I.pdf) |
| **Paper II** | 固定偶数下的真素数与高因子层反向相关 | 11–16 | 给定整行估计与低层容量，指定中心素数对缺失迫使同一 $H$ 上许多余商尺度出现多尺度异常 | 输入 II.1/II.4、低层核选参顺序 | [`paper-II.pdf`](papers/chinese/paper-II.pdf) |
| **Paper III** | 超平方根素因子对奇偶改权的检验 | 17–22 | 超平方根检验识别指定公式及按固定形状执行的半长补偿表 | 输入 III.2/III.3、Bettin–Chandee 参数、特征和总损失与形状间距 | [`paper-III.pdf`](papers/chinese/paper-III.pdf) |
| **附录** | 适用范围、外部输入与文献对照 | 23–24 | 严格区分邻近偶数 / 指定偶数 / 几乎所有偶数量词，并说明例外实零分支在无零输入下为空 | 见 [`tex/goldbach-1214/scope.tex`](tex/goldbach-1214/scope.tex) | 合订本第 23–24 页 |

---

## Reproducing Checks & Building PDFs / 复现核验与编译

### 1. Exact Rational Python Certificate (No External Dependencies)

```bash
python verification/python/check_constants.py
```

Expected output matches [`verification/python/constants-log.txt`](verification/python/constants-log.txt) (`PASS. Finite checks only.`, verifying rational constants, 10,985 finite row tests, and exponent gaps for Papers I–III).

### 2. Lean 4 Finite Lemmas

The finite algebraic/combinatorial transfer lemmas live in [`verification/lean/`](verification/lean/):
- [`RoughOverlap.lean`](verification/lean/RoughOverlap.lean) (6 propositions)
- [`MixedRowTransfer.lean`](verification/lean/MixedRowTransfer.lean) (4 propositions)

Both were checked locally with **Lean 4.36.0** + Mathlib using only the three standard axioms (`propext`, `Classical.choice`, `Quot.sound`); see [`verification/lean/lean-log.txt`](verification/lean/lean-log.txt) and [`VERIFICATION.md`](VERIFICATION.md).

### 3. Rebuilding `Goldbach_1214.pdf` from LaTeX

Requires TeX Live with `ctex` and Fandol fonts (originally compiled with TeX Live 2025 + XeLaTeX):

```bash
cd tex/goldbach-1214
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
# Individual papers:
latexmk -xelatex -interaction=nonstopmode -halt-on-error paper-I.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error paper-II.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error paper-III.tex
```

---

## Curated Literature & Verification Knowledge Base / 精选文献与前沿工具库

[`literature/classic-survey/`](literature/classic-survey/) archives our **Waves 1–11** curated literature knowledge base (synced from [`goldbach-proofs-resources/goldbach-grh-circle-toolkit@4695525`](https://github.com/goldbach-proofs-resources/goldbach-grh-circle-toolkit/tree/4695525/docs/literature), MIT-licensed original summaries & scripts, strict third-party copyright isolation):

- **Clickable Full Catalog / 可点击总目录**：[`literature/classic-survey/CATALOG.md`](literature/classic-survey/CATALOG.md)（**214 篇**已通过 8 项纸笔核查的文献 = **108 篇经典支柱与专著** + **106 篇前沿预印本/显式界/Lean 4 工具仓**，含本仓库 **6 篇研究稿件（Paper A/B/D, Paper I/II/III）**的统一结构化摘要与独立纸笔核查单，另含 **4 篇**隔离排雷台账 `rejected.d/`）。
- **Reproducible Pen-and-Paper Audit Scripts / 19 份纯标准库验算脚本**：[`literature/classic-survey/checks/README.md`](literature/classic-survey/checks/README.md)（零第三方依赖、零网络访问）。
- **Offline CLI Query & Gate / 离线检索与一致性校验**：
  ```bash
  python literature/classic-survey/scripts/lit_index.py --stats
  python literature/classic-survey/scripts/lit_index.py --track classic --domain sieve-theory --brief
  python literature/classic-survey/scripts/check_literature.py
  ```

---

## Open Gaps & Research Notes / 尚待解决的问题

- Across all manuscripts, **pointwise positivity $G(H) > 0$ for every sufficiently large even $H$ remains unproved**.
- In particular, Paper I requires pointwise control of the one-sided error $E_+(H) \le 0.00058\,A(H)$ together with the reflection branch $Z_* \ge -0.45\,M_H$; Paper II's scales vary within a fixed center $H$ while Paper I averages across centers $H$; Paper III excludes specific reweighting families rather than all admissible redistributions.
- Working drafts and historical audit records for the 2026-12-14 snapshot are preserved verbatim in [`notes/2026-12-14/supporting/`](notes/2026-12-14/supporting/). Where notation or scope differs between working notes and the compiled manuscripts, the definitions in `papers/` govern.
