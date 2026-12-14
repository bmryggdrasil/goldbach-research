# 哥德巴赫补数的奇偶性与同一余商上的计数估计

2026 年 12 月 14 日 · 内部初稿 1.0 · 未公开

[24 页中文合订本](Goldbach_1214.pdf) 包含三篇文章、既有研究 A / B / D 的衔接、公开文献对照和核验边界。封面目录可点击。最值得独立查证的是第一篇的解析估计。尚无逐个充分大偶数的证明。

| 稿件 | 合订本页码 | 结论范围 | 优先核查 |
|---|---|---|---|
| [I 同一余商上的奇偶交叠与短区间均分](paper-I.pdf) | 2–10 | 对几乎所有中心，原标记权下两种奇偶有共同下界。推出素数对另需反射分支。 | 式 (I.8) 的小弧、(I.10) 的素数相位、(I.11) 的低频移线，以及 §7 的截断漏量 |
| [II 固定偶数下的真素数与高因子层反向相关](paper-II.pdf) | 11–16 | 给定整行估计和低层容量，指定中心的缺失要求多尺度异常。 | 输入 II.1 和 II.4，低层核的选参顺序，不能由代数消去代替反向估计 |
| [III 超平方根素因子对奇偶改权的检验](paper-III.pdf) | 17–22 | 超平方根检验能识别指定公式及一份按固定形状执行的补偿表。 | 输入 III.2 和 III.3，Bettin–Chandee 参数、特征和总损失、补偿路径及留出的形状间距 |
| 附录 | 23–24 | 旧稿与当前结果的量词和公开参照 | 例外实零条件在所列 Dirichlet 无零输入下对充分大偶数为空 |

## 早期英文论文 A、B、D

三篇英文论文与中文论文 I、II、III 放在同一层。prior/ 中另保留原始文件名的副本。

- [A · 单侧短区间与等差数列中的哥德巴赫数（19 页）](paper-A.pdf)
- [B · 显式强迫界与双合数除数相关（27 页）](paper-B.pdf)
- [D · 同尺度交叠剔除与移位素数奇偶性（31 页）](paper-D.pdf)

## 适合接续核验的具体问题

对同一余商的两个非负读数，第一篇保留了单侧误差 $E_+(H)=\sum_h(B_h-P_h)_+$。纸笔稿给出的区间均方允许孤立例外。若今后能对每个指定中心证明 $E_+(H)\le0.00058A(H)$，并认可文中的反射公式，就能处理 $Z_*\ge-0.45M_H$ 的分支。这个逐点上界和另一个反射分支均未解决。第二篇的多尺度格沿同一中心内部的余商变化，第一篇的平均沿不同中心变化。两种异常集不能直接相消。

## 核验记录

- [RoughOverlap.lean](checks/RoughOverlap.lean) 与 [MixedRowTransfer.lean](checks/MixedRowTransfer.lean) 使用本项目已有的 Lean 4.36.0 和 Mathlib 库在本地重新运行。两次退出码均为 0，共 10 条有限命题。见 [文件散列与公理输出](checks/lean-log.txt)。
- [check_constants.py](checks/check_constants.py) 仅使用 Python 标准库和有理数。运行 python checks/check_constants.py 可复核常数、10,985 个有限代数样例和指定补偿形状的指数间距。见 [输出](checks/constants-log.txt)。
- 完整的频率估计、谱估计、筛法余项与补偿预算都没有经过 Lean 全链核验。未提交 Jenkins，也没有就首创性作全量文献审查。

## 编译和归档

主文件是 [main.tex](main.tex)。安装带 ctex 与 Fandol 字体的 TeX Live 后，在本目录用 latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex 编译。分篇入口是 paper-I.tex、paper-II.tex、paper-III.tex，正文分别在 I.tex、II.tex、III.tex，共用 preamble.tex。主文件另读 scope.tex。本次用 TeX Live 2025 和 XeLaTeX 生成。

交接压缩包附有 supporting/ 中的关键原始笔记和 prior/ 中的 A、B、D 三份英文 PDF。原始笔记属写作依据，保留历史符号及对其他本地文件的引用，未收录完整工作区、Lean 工具链或所有历史依赖。原始稿与本次成稿的定位和符号差异以本次成稿中的定义为准。仅供本地保存及私人复核。
