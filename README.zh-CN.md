<p align="center">
  <img src="docs/assets/logo-placeholder.svg" alt="LayerFlow" width="120" />
</p>

<h1 align="center">LayerFlow</h1>

<p align="center">
  <strong>文档驱动的 AI 辅助开发工作流框架</strong><br/>
  支持 Cursor 和 Claude Code，零运行时依赖，纯工作流。
</p>

<p align="center">
  <a href="https://github.com/layerflow-dev/layerflow/releases"><img src="https://img.shields.io/github/v/release/layerflow-dev/layerflow?style=flat-square&color=blue" alt="Version" /></a>
  <a href="https://github.com/layerflow-dev/layerflow/blob/main/LICENSE"><img src="https://img.shields.io/github/license/layerflow-dev/layerflow?style=flat-square&color=green" alt="License" /></a>
  <a href="https://github.com/layerflow-dev/layerflow/stargazers"><img src="https://img.shields.io/github/stars/layerflow-dev/layerflow?style=flat-square&color=yellow" alt="Stars" /></a>
  <a href="#"><img src="https://img.shields.io/badge/Cursor-Skills-blueviolet?style=flat-square" alt="Cursor" /></a>
  <a href="#"><img src="https://img.shields.io/badge/Claude_Code-Commands-E87443?style=flat-square" alt="Claude Code" /></a>
  <a href="#"><img src="https://img.shields.io/badge/Lang-Markdown%20%2B%20Bash-orange?style=flat-square" alt="Language" /></a>
</p>

<p align="center">
  <a href="README.md">🌐 English</a> · <a href="docs/">📖 文档</a> · <a href="CHANGELOG.md">📋 更新日志</a> · <a href="CONTRIBUTING.md">🤝 贡献指南</a>
</p>

---

## 什么是 LayerFlow？

LayerFlow 是一套**文档驱动的开发工作流**，同时支持 [Cursor](https://cursor.com)（Agent Skills）和 [Claude Code](https://docs.anthropic.com/en/docs/claude-code)（slash commands）。不需要安装 CLI，不需要运行时，不需要额外配置文件。

七个技能构成一条完整的开发流水线——从项目初始化到代码评审——每个决策都记录在共享的 `memory_bank/` 中，AI 代理在执行前会先阅读这些文档。

```
/layerflow-init  →  /layerflow-plan  →  /layerflow-analyze  →  /layerflow-impl  →  /layerflow-review
                          ↑                                            |
                    /layerflow-spec                              反馈循环
                    /layerflow-arch
```

> **一句话概括：** LayerFlow 教 AI 代理*如何思考你的项目*——而不仅仅是如何写代码。

---

## 为什么选择 LayerFlow？

| 痛点 | 没有 LayerFlow | 有了 LayerFlow |
|------|----------------|----------------|
| **上下文丢失** | AI 跨会话遗忘决策 | `memory_bank/index.md` 持续传递已确认的决策 |
| **输出不一致** | 每次提示产出质量参差不齐 | 结构化的技能强制执行一致的工作流阶段 |
| **缺少架构设计** | 先写代码，后悔莫及 | 可选的 `spec` 和 `arch` 阶段，代码之前先设计 |
| **不可追溯** | "我们为什么这样构建的？" | 每个决策都有链路：需求 → 任务 → 实现 |
| **评审负担重** | 手动评审，缺乏上下文 | AI 多角色评审，拥有完整项目上下文 |
| **项目规模不匹配** | 100行脚本和万行应用用同一流程 | 两条路径：小项目跳过阶段，复杂项目全量使用 |

---

## 快速开始

### 安装

```bash
# 克隆并安装到你的项目
git clone https://github.com/layerflow-dev/layerflow.git
cd layerflow
./install.sh /path/to/your/project

# 或者一行命令
curl -sL https://raw.githubusercontent.com/layerflow-dev/layerflow/main/install.sh | bash -s /path/to/your/project
```

安装器会自动检测你的平台，也可以手动指定：

```bash
./install.sh /path/to/project --cursor    # 仅 Cursor
./install.sh /path/to/project --claude    # 仅 Claude Code
./install.sh /path/to/project --both      # 两个平台都装
```

| 平台 | 安装内容 | 安装位置 |
|------|----------|----------|
| **Cursor** | Agent Skills + Rules | `.cursor/skills/` + `.cursor/rules/` |
| **Claude Code** | Slash Commands | `.claude/commands/` |

### 第一个工作流

在 Cursor 或 Claude Code 中使用方式完全相同：

```bash
# 1. 在 Cursor 或 Claude Code 中打开你的项目
# 2. 初始化 LayerFlow
/layerflow-init

# 3. 规划任务
/layerflow-plan

# 4. 分析某个具体任务
/layerflow-analyze FEAT-用户登录

# 5. 实现它
/layerflow-impl FEAT-用户登录

# 6. 代码评审
/layerflow-review
```

就这么简单。每一步都基于上一步产出的文档。

---

## 七大技能

```mermaid
graph TD
    Init["🏗️ /layerflow-init<br/>项目初始化"] --> Spec
    Spec["📋 /layerflow-spec<br/>需求分解"] --> Arch
    Arch["🏛️ /layerflow-arch<br/>架构设计"] --> Plan
    Plan["🗺️ /layerflow-plan<br/>任务规划"] --> Analyze
    Analyze["🔍 /layerflow-analyze<br/>任务分析"] --> Impl
    Impl["⚡ /layerflow-impl<br/>代码实现"] --> Review
    Review["🔎 /layerflow-review<br/>代码评审"]

    Impl -->|"缺少上下文"| Analyze
    Analyze -->|"需要重新规划"| Plan
    Plan -->|"范围变更"| Spec
    Analyze -->|"创建依赖任务"| Analyze
    Review -->|"发现问题"| Analyze
    Review -->|"确认修复"| Impl

    style Init fill:#4CAF50,stroke:#333,color:#fff
    style Spec stroke-dasharray: 5 5
    style Arch stroke-dasharray: 5 5
    style Plan fill:#2196F3,stroke:#333,color:#fff
    style Analyze fill:#FF9800,stroke:#333,color:#fff
    style Impl fill:#9C27B0,stroke:#333,color:#fff
    style Review fill:#F44336,stroke:#333,color:#fff
```

> **虚线 = 可选。** 小项目可以直接从 `init` → `plan`。项目复杂时再使用 `spec` 和 `arch`。

| 技能 | 命令 | 功能说明 |
|------|------|----------|
| **初始化** | `/layerflow-init` | 搭建 `memory_bank/`、`AGENTS.md` 和项目文档。询问项目类型、技术栈和任务分类。 |
| **需求** | `/layerflow-spec` | 将 PRD/需求文档分解为结构化的 `specs/*.md` 和 `acceptance.md`。*小项目可跳过。* |
| **架构** | `/layerflow-arch` | 根据需求设计 `architecture.md`、`interfaces.md` 和 `glossary.md`。*小项目可跳过。* |
| **规划** | `/layerflow-plan` | 批量创建 `tasks/*.md` 任务文件，含依赖 DAG、优先级和 `roadmap.md`。 |
| **分析** | `/layerflow-analyze TASK` | 深入分析单个任务——探索代码、讨论方案、补充计划。不写代码。 |
| **实现** | `/layerflow-impl TASK` | 就绪检查 → 风险评估 → 编写代码 → 验证 → 更新任务状态。 |
| **评审** | `/layerflow-review` | 多角色代码评审（安全、性能、可维护性），评审结果回写到任务文档。 |

---

## 两条路径，一个框架

### 🚀 小型项目

适用于个人项目、原型开发或需求明确的场景：

```
/layerflow-init    →  初始化项目文档
/layerflow-plan    →  直接规划任务
/layerflow-analyze →  讨论每个任务的实现方案
/layerflow-impl    →  实现
/layerflow-review  →  合并前评审
```

### 🏗️ 复杂项目

适用于团队项目、需求模糊或需要架构设计的系统：

```
/layerflow-init    →  初始化项目文档
/layerflow-spec    →  从 PRD 分解需求
/layerflow-arch    →  设计系统架构
/layerflow-plan    →  基于需求和架构推导任务
/layerflow-analyze →  深入分析每个任务
/layerflow-impl    →  带风险评估的实现
/layerflow-review  →  多角色评审
```

---

## 工作原理

### 记忆库（Memory Bank）

每个 LayerFlow 项目维护一个 `memory_bank/` 目录——AI 代理在行动前阅读的唯一事实来源。

```
memory_bank/
├── index.md           # 统一入口 + 已确认的决策
├── requirements.md    # 结构化需求
├── architecture.md    # 系统设计
├── glossary.md        # 领域术语表
├── roadmap.md         # 任务全景与优先级
├── interfaces.md      # API 契约（如适用）
├── acceptance.md      # 验收标准检查表
├── specs/             # 详细需求规格
│   ├── 01_用户认证.md
│   └── 02_数据模型.md
└── tasks/             # 单个任务计划
    ├── FEAT-用户登录.md
    ├── API-支付回调.md
    └── UI-仪表盘.md
```

### 决策传递机制

决策不会在会话间丢失，它们这样流转：

```
┌──────────────────────────────────────────────────┐
│              memory_bank/index.md                 │
│              已确认决策区域                         │
│                                                   │
│  每个技能 追加 已确认的结论                          │
│  下游技能 读取 以跳过已回答的问题                     │
└────────┬─────────────────────────┬───────────────┘
         │                         │
    ┌────▼────┐             ┌──────▼──────┐
    │  spec   │             │    arch     │
    │  追加   │             │    追加     │
    └────┬────┘             └──────┬──────┘
         │                         │
         └───────────┬─────────────┘
               ┌─────▼─────┐
               │   plan    │
               │   读取    │
               └─────┬─────┘
                     │
               ┌─────▼──────┐
               │  analyze   │
               │ 读取+写入  │
               └─────┬──────┘
                     │
               ┌─────▼─────┐
               │   impl    │
               │   读取    │
               └─────┬─────┘
                     │
               ┌─────▼──────┐
               │  review    │
               │  回写结果  │
               └────────────┘
```

### 交互深度

每个需要澄清问题的技能都提供两个深度级别：

| 级别 | 问题数 | 适用场景 |
|------|--------|----------|
| **快速** (Quick) | 5–15 | 小项目、需求明确、时间紧迫 |
| **详细** (Detailed) | 15–30+ | 复杂项目、需求模糊、关键系统 |

### 共享审计清单

`layerflow-common/audit-checklist.md` 定义了写后验证项。每个技能引用通用项并追加自身专属项，确保整个工作流的质量一致性。

---

## LayerFlow 对比其他工具

| 特性 | LayerFlow | GSD | Aider | 原始提示词 |
|------|-----------|-----|-------|------------|
| **运行时** | 无（Skills / Commands） | CLI + Pi SDK | CLI + Git | 无 |
| **安装** | 复制文件即可 | `npm install -g` | `pip install` | 不需要 |
| **上下文持久化** | `memory_bank/` 文档 | `.gsd/` 状态文件 | Git 历史 | 手动复制粘贴 |
| **工作流结构** | 7 个可组合技能 | 状态机 + 自动模式 | 编辑/提交循环 | 临时性 |
| **架构阶段** | 内置（可选） | 研究 + 规划 | 无 | 无 |
| **决策追踪** | `index.md` 中的已确认决策 | `DECISIONS.md` | 无 | 无 |
| **多角色评审** | 内置 | 无 | 无 | 无 |
| **项目规模适配** | 自适应（跳过阶段） | 固定流水线 | 单文件聚焦 | 按提示 |
| **中文支持** | 原生（中文文件名/工作流） | 英文为主 | 任意 | 任意 |
| **成本** | 免费（使用你的 Cursor 订阅） | API 按 token 计费 | API 按 token 计费 | API 按提示计费 |

---

## 项目结构

```
layerflow/
├── README.md                          # 英文文档
├── README.zh-CN.md                    # 本文件
├── LICENSE                            # MIT 许可证
├── CONTRIBUTING.md                    # 贡献指南
├── CHANGELOG.md                       # 版本历史
├── install.sh                         # 智能安装脚本（自动检测平台）
│
├── skills/                            # ── Cursor Agent Skills ──
│   ├── layerflow-common/              # 共享审计项 + 技能导航
│   ├── layerflow-init/                # 项目初始化技能
│   ├── layerflow-spec/                # 需求分解技能
│   ├── layerflow-arch/                # 架构设计技能
│   ├── layerflow-plan/                # 批量任务规划技能
│   ├── layerflow-analyze/             # 单任务深入分析技能
│   ├── layerflow-impl/                # 代码实现技能
│   └── layerflow-review/              # 多角色代码评审技能
│
├── commands/                          # ── Claude Code Slash Commands ──
│   ├── layerflow-init.md              # /layerflow-init
│   ├── layerflow-spec.md              # /layerflow-spec
│   ├── layerflow-arch.md              # /layerflow-arch
│   ├── layerflow-plan.md              # /layerflow-plan
│   ├── layerflow-analyze.md           # /layerflow-analyze TASK
│   ├── layerflow-impl.md              # /layerflow-impl TASK
│   └── layerflow-review.md            # /layerflow-review
│
├── rules/                             # ── 共享规则 ──
│   ├── code-conventions.mdc           # 通用代码风格规则
│   └── commit-conventions.mdc         # Git 提交信息规范
│
├── docs/                              # 详细文档
└── .github/                           # Issue/PR 模板
```

---

## 文档

| 文档 | 说明 |
|------|------|
| [快速开始](docs/getting-started.md) | 安装、首次运行、基本用法 |
| [工作流指南](docs/workflow-guide.md) | 完整流水线的逐步教程 |
| [技能参考](docs/skills-reference.md) | 每个技能的详细 API |
| [记忆库](docs/memory-bank.md) | 文档架构的工作原理 |
| [自定义](docs/customization.md) | 适配任务类型、命名和工作流 |
| [常见问题](docs/faq.md) | 常见问题与故障排除 |

---

## 系统要求

以下任选其一：

- [Cursor](https://cursor.com) IDE（任何支持 Agent Skills 的版本），**或者**
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI

没了。不需要 Node.js，不需要 Python，不需要额外的 API Key。

---

## 参与贡献

欢迎贡献！请参阅 [CONTRIBUTING.md](CONTRIBUTING.md) 了解指南。

- 🐛 [报告 Bug](https://github.com/layerflow-dev/layerflow/issues/new?template=bug_report.md)
- 💡 [功能建议](https://github.com/layerflow-dev/layerflow/issues/new?template=feature_request.md)
- 📖 [改进文档](https://github.com/layerflow-dev/layerflow/pulls)

---

## Star 历史

<a href="https://star-history.com/#layerflow-dev/layerflow&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=layerflow-dev/layerflow&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=layerflow-dev/layerflow&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=layerflow-dev/layerflow&type=Date" />
 </picture>
</a>

---

## 许可证

[MIT](LICENSE) — 随意使用。

---

<p align="center">
  <strong>别再手动提示了，让工作流起来。</strong><br/>
  运行 <code>./install.sh</code>，然后在 Cursor 或 Claude Code 中输入 <code>/layerflow-init</code>。
</p>
