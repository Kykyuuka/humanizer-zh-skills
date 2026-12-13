# 中文 Humanizer Skills

> 五个按**文体**切分的「去 AI 味」skill。同一个目标，五种不同的做法——因为公文的人味是「能追责」，小说的人味是「代价」，学术的人味是「敢下能被反驳的判断」。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Skills](https://img.shields.io/badge/skills-5-blue.svg)](#五个-skill)

---

## 目录

1. [为什么按文体积分](#一为什么按文体积分)
2. [五个 skill](#二五个-skill)
3. [选哪个：决策树](#三选哪个决策树)
4. [共用底层](#四共用底层)
5. [安装](#五安装)
6. [来源与致谢](#六来源与致谢)
7. [许可](#七许可)

---

## 一、为什么按文体积分

主流的去 AI 味 skill 是一份通用清单：删破折号、拆三段排比、少用「此外」。这份清单在公众号里有效，套到公文上就是灾难——把「扎实推进」改成「好好干」，不是去 AI 味，是失格。

所以这里按文体拆成五个：

| 文体 | 人味在哪 | 改错方向的后果 |
|------|----------|----------------|
| 公众号 / 知乎 / 口播 | 具体的人 + 有边界的判断 + 念得出来的节奏 | 改成规整书面语，立刻露馅 |
| 公文 / 汇报 / 邮件 | 能追责：谁、做什么、何时、什么标准 | 改成口语，直接失格 |
| 学术 | 可被反驳的主张 + 准确的边界 | 改成博客腔，审稿人一眼看出 |
| 技术文档 | 照着做得通：默认值、错误码、限制 | 改成「更完整」，反而更空 |
| 小说 / 网文 | 节奏 + 代价 + 具体的颗粒 | 节奏被削平，爽点没了 |

## 二、五个 skill

| Skill | 覆盖 | 默认档 | 核心机制 |
|-------|------|--------|----------|
| [`humanizer-zh-social`](skills/humanizer-zh-social/SKILL.md) | 公众号、知乎、口播 | L2 | 前 100 字给冲突；口播单句 ≤25 字 |
| [`humanizer-zh-official`](skills/humanizer-zh-official/SKILL.md) | 通知、请示、报告、述职、邮件 | L1（公文）/ L3（邮件） | 五要素补齐法：谁·做什么·何时·什么标准·找谁 |
| [`humanizer-zh-academic`](skills/humanizer-zh-academic/SKILL.md) | 论文、摘要、开题、综述 | L2 | 把「意义」换成系数 + 边界；综述要判决不要罗列 |
| [`humanizer-zh-techdoc`](skills/humanizer-zh-techdoc/SKILL.md) | README、API、手册、排障 | L1 | 步骤三件套、报错三段式、版本三行 |
| [`humanizer-zh-fiction`](skills/humanizer-zh-fiction/SKILL.md) | 小说、网文、短篇 | 按诊断分档 | L1 十二条硬清零 + 节奏八条 + 减空洞加颗粒 |

每份的内部结构一致：`适用边界 → 文体标准 → 分级清单 → 强度档 → 改写手法（含 Before/After）→ 红线 → 验收 → 来源`。

## 三、选哪个：决策树

```
文本要发到哪？
│
├─ 机关 / 单位 / 对外正式沟通 → official（公文 L1，别上 L3）
├─ 期刊 / 学位论文 / 开题     → academic
├─ 文档站 / README / 手册     → techdoc（优先 L1，大重构风险高）
├─ 小说 / 网文 / 短篇         → fiction（长度浮动 ±20%）
└─ 公众号 / 知乎 / 短视频     → social
```

拿不准时的三个判断：读者要「照着做」→ techdoc；要「判断真假」→ academic；要「继续看下去」→ social 或 fiction。

## 四、共用底层

五份文件里不变的部分只有三条。

### 4.1 AI 味 = 太平均

模型每一步都在挑「对最多读者都安全」的说法。安全就是平均，平均就是对谁都不具体。

由此有个反直觉结论：**把「因此」换成「所以说」不算改**——那只是把「平均的正式」换成「平均的口语」。加语气词是伪解。

唯一的真出路是**特异性**：具体数字、具体人名、具体时间地点、一次性的细节、真实的不确定和立场。判据：**把名词删掉一半，意思有没有损失？** 有损失才是有信息量。

### 4.2 三条铁律

1. **零新增**——不加入原文没有的数字、人名、时间、引用、案例。编细节来「增加人味」是造假。
2. **不承诺过检测**——可以改清晰度、特异性、声音，但不做检测规避，不帮降 AI 率。
3. **不改文体**——去 AI 味不是把一切改成口语。公文要规范，论文要克制，文档要精确，小说要节奏。

### 4.3 验收骨架

- **事实零损失**：数字、引文、人名、因果断言，改后都还在
- **盲测**：改前改后混在一起，认不出哪段是 AI 写的
- **读出声**：连着念不磕巴

## 五、安装

### 一键脚本（推荐）

```bash
git clone https://github.com/Kykyuuka/humanizer-zh-skills.git
cd humanizer-zh-skills
./install.sh                       # 装到 ~/.agents/skills
./install.sh ~/.claude/skills      # 装到 Claude Code
```

```powershell
git clone https://github.com/Kykyuuka/humanizer-zh-skills.git
cd humanizer-zh-skills
.\install.ps1                                     # 装到 ~\.agents\skills
.\install.ps1 -Target "$HOME\.claude\skills"      # 装到 Claude Code
```

### 手动复制

```bash
cp -r skills/* ~/.claude/skills/
```

```powershell
Copy-Item -Recurse -Force .\skills\* "$env:USERPROFILE\.agents\skills\"
```

### 注意

五个 skill 的触发词已按文体错开，可以同时挂。但**不要再同时挂一个通用 humanizer**（比如只吃「去 AI 味」的那类）——触发词重叠时模型会随机挑一个，行为不可预期。

## 六、来源与致谢

本仓库不是从零发明。文体规则大量来自三个上游，逐条标注在每份 SKILL.md 的最后一节。详见 [SOURCES.md](SOURCES.md)。

特别感谢：

- [blader/humanizer](https://github.com/blader/humanizer) — 「AI 写作特征」这套模式清单的源头，基于 Wikipedia *Signs of AI writing*
- [op7418/Humanizer-zh](https://github.com/op7418/Humanizer-zh) — 中文汉化版
- [qi531416/novel-humanize](https://github.com/qi531416/novel-humanize) — 小说方向的 L1–L4 与三十招技法
- [zenstory-ai/oh-story-claudecode](https://github.com/zenstory-ai/oh-story-claudecode) — `story-deslop`，三层诊断与文风裁决
- `junci003/zh-humanizer`、`andyxcg/humanizer`、`clarezoe/chinese-humanizer` — 分级清单、五文体模式、体裁 playbook

## 七、许可

[MIT](LICENSE)。上游中 `oh-story-claudecode`、`Humanizer-zh` 为 MIT，`awesome-novel-skills` 为 CC0；引用关系见 [SOURCES.md](SOURCES.md)。

---

*如果你只想装一个通用的，那这个仓库不是最优解——用上游的通用版更好。这里解决的是「通用规则在具体文体里失效」的问题。*
