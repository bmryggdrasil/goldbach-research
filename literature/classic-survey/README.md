# 哥德巴赫猜想精选文献与前沿数学工具库（`literature/classic-survey/`）

本二级目录收录我们在 **Waves 1–11** 中系统梳理、逐篇完成 8 项纸笔核查并配套纯标准库验算脚本的哥德巴赫猜想经典文献与前沿数学工具知识库，同步自上游开源仓库 [`goldbach-proofs-resources/goldbach-grh-circle-toolkit`](https://github.com/goldbach-proofs-resources/goldbach-grh-circle-toolkit/tree/4695525/docs/literature)（提交 `4695525`，Waves 1–11 完整快照）。

> **快速浏览全部条目**：可直接打开 clickable 总目录 [`CATALOG.md`](./CATALOG.md)，或使用下方零依赖 Python 离线检索 CLI。
> **实时统计（单一事实源）**：
> ```bash
> python literature/classic-survey/scripts/lit_index.py --stats
> ```

---

## 一、目录结构

```text
literature/classic-survey/
├── README.md          # 本说明文档、检索命令与版权/协议声明
├── CATALOG.md         # 全部 214 篇已收录文献与 4 篇排雷条目的可点击中文总目录
├── SCHEMA.md          # 机器可读分片与 8 项纸笔核查单契约
├── TAXONOMY.json      # 受控领域、方法、假设与核查状态词表
├── index.d/           # 214 份 L1 轻量 JSON 索引分片（108 篇 classic + 106 篇 frontier）
├── digests/           # 214 份 L2 中文结构化精华摘要 + 纸笔核查单（与 index.d 严格 1:1）
├── rejected.d/        # 4 份隔离排雷台账（存在致命错误或已撤稿预印本，防重复踩坑）
├── checks/            # 19 份纯 Python 3 标准库可复跑纸笔验算脚本 + 清单 README
├── scripts/           # 4 份零依赖离线检索 / 校验 / 去重 / 按需拉取 CLI
└── state/             # 各数据源水位线、检索历史账本与候选队列分片
```

---

## 二、离线检索与一键复核命令（零第三方依赖）

在仓库根目录执行：

```bash
# 1. 查看实时统计（当前快照：214 篇已收录 = 108 经典 + 106 前沿，4 篇隔离）
python literature/classic-survey/scripts/lit_index.py --stats

# 2. 按轨道 / 领域 / 假设 / 关键词检索 L1 精简列表
python literature/classic-survey/scripts/lit_index.py --track classic --domain sieve-theory --brief
python literature/classic-survey/scripts/lit_index.py --domain parity-barrier --brief
python literature/classic-survey/scripts/lit_index.py --query "Goldbach" --brief

# 3. 阅读指定条目的 L2 结构化精华摘要与纸笔核查单
python literature/classic-survey/scripts/lit_index.py --id chen-1973-large-even-integer --show-digest

# 4. 排查被隔离拒收的错误/撤稿文献（防踩坑）
python literature/classic-survey/scripts/lit_index.py --include-rejected --board

# 5. 运行全库一致性与 8 项纸笔核查门禁
python literature/classic-survey/scripts/check_literature.py
```

19 份独立数值/代数验算脚本目录与一键复跑命令见 [`checks/README.md`](./checks/README.md)。

---

## 三、版权红线、来源归属与开源协议

1. **来源归属（Provenance）**：本文献知识库子系统原创整理自 [`goldbach-proofs-resources/goldbach-grh-circle-toolkit`](https://github.com/goldbach-proofs-resources/goldbach-grh-circle-toolkit)（`docs/literature/` 与 `scripts/lit_*.py`, `scripts/check_literature.py`，commit `4695525`），保留跨仓 Lean 工具模块与障碍图谱的原始 GitHub 链接以便回溯对照。
2. **纯公益非营利与 MIT 协议**：由我们独立原创编写的索引分片、受控词表、独立中文精华摘要、勘误记录、纯标准库验算脚本及检索 CLI 遵循 **MIT License** 与严格非营利公益学术定位。
3. **严格第三方版权隔离**：本目录绝不收录任何受版权保护的期刊论文 PDF、专著扫描件（如 AMS GSM / Springer / OUP / CUP 专著仅作 `closed_bibliographic_only` 章节导航与官方 DOI 指针）或第三方源码镜像；一切原文献著作权归原作者与原出版机构所有。
