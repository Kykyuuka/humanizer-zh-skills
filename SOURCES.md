# 来源与致谢

本仓库的文体规则不是凭空写的。以下逐条说明每个上游提供了什么、以什么许可分发、核对到什么程度。

## 一、上游清单

| 上游 | 链接 | 许可 | 核对状态 | 贡献 |
|------|------|------|----------|------|
| `qi531416/novel-humanize` | https://github.com/qi531416/novel-humanize | 未声明（README 可见） | ✅ 全仓库 8 文件已拉取核对 | fiction 的 L1 十二条、诊断分档、30 招技法、节奏八条 |
| `zenstory-ai/oh-story-claudecode` → `story-deslop` | https://github.com/zenstory-ai/oh-story-claudecode | MIT | ✅ 5 文件已拉取核对 | fiction 的三层诊断、文风裁决、破折号保留的例外 |
| `op7418/Humanizer-zh` | https://github.com/op7418/Humanizer-zh | MIT | ✅ 5 文件已拉取核对 | 24 条模式清单（底表） |
| `UnderleveledBuilder/awesome-novel-skills` | https://github.com/UnderleveledBuilder/awesome-novel-skills | CC0-1.0 | ✅ 11 文件已拉取核对 | 小说 skill 生态索引 |
| `junci003/zh-humanizer` | https://clawhub.ai/junci003/skills/zh-humanizer | 未声明 | ✅ 详情页全文 | T1/T2/T3 分级、L1–L3 强度档、量化判据、反模式表 |
| `andyxcg/humanizer` v2.2.0 | https://skillhub.360.com/skills/andyxcg/humanizer | 未声明 | ✅ 详情页全文 | 五文体模式、文学装置保留判据、中文特有问题 |
| `clarezoe/chinese-humanizer` v1.0.1 | https://docs.clawhub.ai/clarezoe/skills/chinese-humanizer | MIT-0 | ✅ 详情页全文 | 四类体裁 playbook、作者声音校准、integrity boundaries |
| `blader/humanizer` | https://github.com/blader/humanizer | MIT | ⚠️ 二手引用 | 模式清单的理论源头 |

> `blader/humanizer` 的理论基础是 Wikipedia 的 [Signs of AI writing](https://en.wikipedia.org/wiki/Signs_of_AI_writing)，由 WikiProject AI Cleanup 维护。

## 二、逐文件归属

### `humanizer-zh-social`

| 内容 | 来源 |
|------|------|
| T1/T2 的段末升华、万能连接词、形容词通胀、假共鸣、无源引用 | `junci003/zh-humanizer` |
| 社媒的「AI 味 = 生硬书面 + 假热情」判定，别反过来改正经 | `andyxcg/humanizer` 社媒模式 |
| 内容类「角度+场景+判断+节奏」、知乎结论先行、口播切短信息单元 | `clarezoe/chinese-humanizer` genre defaults |
| 开头 100 字、口播 ≤25 字、验收 7 条 | 本仓库原创 |

### `humanizer-zh-official`

| 内容 | 来源 |
|------|------|
| 允许规范表达/四字格/既定套语，只删黑话连发 | `andyxcg/humanizer` 公文模式 |
| 赋能/闭环/抓手/协同/沉淀/打通/夯实 黑话表 | 同上「中文特有问题」 |
| L1 适合公文、不动句式的强度设计 | `junci003/zh-humanizer` |
| 专业类 precision first、不口语化 | `clarezoe/chinese-humanizer` |
| 五要素补齐法、动词复活法、汇报主语、邮件三句式 | 本仓库原创 |

### `humanizer-zh-academic`

| 内容 | 来源 |
|------|------|
| 空洞意义句、三段式贡献、无引证归因、未来展望套话 | `junci003/zh-humanizer` 的学术化改写 |
| 学术模式允许项与红线（术语、被动语态、不口语化） | `andyxcg/humanizer` 学术模式 |
| 不承诺过检测 / 不编造 / 证据锚点 | `clarezoe/chinese-humanizer` |
| 主张替换法、综述对话法、边界三句、摘要四句骨架 | 本仓库原创 |

### `humanizer-zh-techdoc`

| 内容 | 来源 |
|------|------|
| 营销腔、铺垫开头、假完整、模糊量词 | `junci003/zh-humanizer` 的文档化改写 |
| 绝不给技术文本加口语的体裁边界 | `clarezoe/chinese-humanizer` |
| 规范表达是功能不是缺陷 | `andyxcg/humanizer` 公文模式 |
| 步骤三件套、报错三段式、版本三行、术语对照表 | 本仓库原创 |

### `humanizer-zh-fiction`

| 内容 | 来源 |
|------|------|
| L1 十二条硬清零（破折号、禁用词、套话、「」引号、冒号、比喻两类、开头禁镜头、对称排比、「他知道」句、句号 5–8/百字） | `qi531416/novel-humanize` `references/checklist.md` |
| 诊断分档表 7 项阈值、五维风险 | 同上 `diagnosis.md` |
| 情绪外化、私人细节、糙话走神记错、闲笔无用道具、干扰项、对话 30–45%、节奏八条 | 同上 `techniques.md` |
| 长度 ±20%、保剧情不 OOC | 同上 `SKILL.md` |
| 三层诊断、保留作者文风、不把网文改成严肃文学、保留标准破折号 | `zenstory-ai/oh-story-claudecode` `story-deslop` |
| 文学装置保留的三条判据 | `andyxcg/humanizer` 小说模式 |

## 三、改编原则

1. **不整段复制**：上游的规则被重新组织进「适用边界 → 标准 → 清单 → 强度档 → 手法 → 红线 → 验收」的统一骨架，并按文体重写示例。
2. **冲突显式裁决**：当上游互相矛盾时（如破折号清零 vs 保留），在文末给出取舍表，而不是悄悄选一个。
3. **标注可信度**：每条规则标 ✅ 已核对原文 / ⚠️ 仅二手引用，便于后续校对。
4. **补写部分明示**：上游只有一句原则、没有操作细则的地方，标为「本仓库原创」。

## 四、如果你要再分发

- 本仓库原创部分：MIT
- `oh-story-claudecode`、`Humanizer-zh`：MIT，保留版权声明即可
- `awesome-novel-skills`：CC0，无限制
- `novel-humanize`、`junci003/zh-humanizer`、`andyxcg/humanizer`：**未声明许可**，再分发前建议联系作者
