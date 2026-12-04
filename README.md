# go-chaoyue-workflows

参考 [Matt Pocock 的 skills 工作流](https://github.com/mattpocock/skills) 后为开发新手做的中文简化版，非官方移植。保留先查证再追问、按行为写验收、把工作拆成可独立交付的任务、验证通过后再推进，以及用测试和设计防止问题复发的做法。

六个开发阶段各自独立，可按需安装，也能串成完整流程。用项目里的 Markdown 文件记录决定和进度，不需要议题系统或 MCP。开发默认派两类真实子代理：一个做实施，另一个独立验证。

## 安装

下载或克隆仓库。`skills/` 下每个文件夹都是一个完整的 skill，选一个或全选，不需要总入口。将选中的**整个文件夹**放入工具的 skills 目录；只复制 `SKILL.md` 会缺参考文件和模板。

| 工具 | 常见用户级目录或入口 |
| --- | --- |
| Claude Code | `~/.claude/skills/` |
| Codex | `~/.agents/skills/` |
| OpenCode | `~/.config/opencode/skills/` |
| Magpie | 在 Library 中导入所需文件夹，再同步到目标工具 |

使用 [Skills CLI](https://github.com/vercel-labs/skills) 的话，也可以交互式安装：

```sh
npx skills add lalalanull/go-chaoyue-workflows
```

只想装其中几个 skill，或安装时没看到新增的入口，可以先列出 GitHub 上可安装的名称，再按名称安装。例如，只安装故障诊断和改动影响分析：

```sh
npx skills@latest add lalalanull/go-chaoyue-workflows --list
npx skills@latest add lalalanull/go-chaoyue-workflows --skill chaoyue-debug chaoyue-impact
```

要在所有项目使用，安装时加 `-g`。只想给某个工具安装，可以加 `-a opencode`，或换成实际使用的工具。`--list` 只列出远端可安装的 skill。用 `npx skills list` 查看当前项目已安装的 skill，用 `npx skills list -g` 查看全局安装。

## 第一次用

在实际项目目录打开会话。下面是支持斜杠调用 skill 的工具（如 Claude Code）的写法。Codex 用 `$chaoyue-setup`；OpenCode 不把所有 skill 自动注册为 `/` 命令，可点名要求加载 `chaoyue-setup`。其他阶段同理。

```text
/chaoyue-setup 初始化这个项目。
/chaoyue-clarify 帮我弄清 CSV 导出的范围。
/chaoyue-spec 把已确认的决定写成可验收规格。
/chaoyue-plan 只把 docs/export-spec.md 拆成任务，先不改代码。
/chaoyue-dev 实施已授权任务。
/chaoyue-retro 复盘刚完成的事项。
/chaoyue-status 查看 CSV 导出进度。
/chaoyue-resume 继续 CSV 导出。
```

可选的 `/chaoyue-run run` 会串起六步，并在关键决定、规格确认、方案确认和实施授权处停下来。你可以在看过方案后说「按这个方案实施」，或者只授权先做一项。阶段 skill 只做命名的那一步；换会话后，可用 `chaoyue-resume` 从项目记录继续。工具没有子代理能力时，实施先停下，等你明确同意才走单代理例外。

没有 `AGENTS.md` 时，`setup` 才会创建。真正开始做事项后，进度保存在项目的 `docs/workflow/<事项名>/` 下。`workflow.md` 写决定、验收和确认，`tasks.md` 写任务状态与验证结果。

## 阶段名称

中间一列是推荐展示名，最后一列是备选展示名；左边的 `chaoyue-*` 才是实际可独立安装和调用的 skill ID。

| 入口 | 推荐名 | 备选名 |
| --- | --- | --- |
| `chaoyue-setup` | `start-project` 项目起步 | `scan-project`、`init-project` |
| `chaoyue-clarify` | `clarify-needs` 问清需求 | `ask-one`、`check-assumptions` |
| `chaoyue-spec` | `write-spec` 写验收规格 | `define-done`、`shape-spec` |
| `chaoyue-plan` | `slice-work` 拆可演示任务 | `plan-slices`、`map-tasks` |
| `chaoyue-dev` | `build-and-prove` 做完并验收 | `implement-task`、`verify-each` |
| `chaoyue-retro` | `prevent-repeat` 复盘防重犯 | `review-lessons`、`run-retro` |
| `chaoyue-views` | 选人物启发的多视角评审 | `design-debate`、`decision-panel` |

`chaoyue-status`（只读检查）和 `chaoyue-resume`（从磁盘续跑）也可独立安装。

## 可选：改旧代码前先查清楚

按眼前的问题选一个入口，不用四个都跑：

| 要回答的问题 | 入口 |
| --- | --- |
| 这段代码现在怎么工作？ | [`chaoyue-how`](skills/chaoyue-how/SKILL.md) 沿入口追到结果。 |
| 当初为什么这么做？ | [`chaoyue-why`](skills/chaoyue-why/SKILL.md) 查设计记录和 Git 历史。 |
| 这次失败是怎么发生的？ | [`chaoyue-debug`](skills/chaoyue-debug/SKILL.md) 先复现，再用证据定位原因。 |
| 改这里会影响谁？ | [`chaoyue-impact`](skills/chaoyue-impact/SKILL.md) 查调用方，并验证最关键的兼容性假设。 |

```text
/chaoyue-how scripts/sync-skills.sh --check 怎么发现阶段说明的副本不同步？
/chaoyue-why 为什么需求澄清会继续追问没有现成资料的项目？
/chaoyue-debug 导出的 CSV 偶尔为空，先定位原因，不改代码。
/chaoyue-impact 如果把 CSV 的订单编号列改名，哪些使用方可能受影响？
```

这四个入口受 Poteto 的工作方法启发，可以单独安装，不需要 MCP 或子代理。它们只在你点名时运行，不修改项目文件，也不自动开始实施。在 OpenCode 中可以说「用 `chaoyue-debug` 先定位这次失败」。

确定要改什么后，可以用 `chaoyue-clarify` 问清范围。跨模块修改共享接口、数据或状态归属时，`chaoyue-plan` 会写清边界、受影响的调用方和验证方法；实施高风险改动时，`chaoyue-dev` 的独立验证者会额外检查一项容易漏掉的回归。

## 可选：测试自己写的 Skill

想检查某个 Skill 时，安装 [`chaoyue-skill-test`](skills/chaoyue-skill-test/SKILL.md)。先给几道真实问题，不必预先知道标准答案；看过实际输出后，再指出哪里有用、不对、缺失或多余。确认的问题会整理成可重跑的回归案例。它只在你点名时运行，默认不改被测 Skill。

```text
/chaoyue-skill-test 帮我看看 chaoyue-clarify 的效果。我会给你几个真实问题。
```

## 可选：多视角对话

卡在范围或方案取舍时，可以先暂停当前阶段，调用独立的 `chaoyue-views`。它不是第七步，不召集评审也能走完流程。

```text
/chaoyue-views 用乔布斯、马斯克两个视角聊聊：首版 CSV 导出要不要加字段配置？
```

可以选择乔布斯、马斯克、芒格、贝索斯、新手视角，或混评。每个视角聚焦不同问题，混评会把实质分歧摆出来，给一个可验证的下一步。受公开材料启发的模拟，不代表人物本人；默认只讨论，不改规格或代码，决定仍由你确认。设计参考 [女娲 · nuwa-skill](https://github.com/alchaincyf/nuwa-skill)，不需要额外安装它。

## 可选：提高目标

如果手上已有一个任务，但想先判断它能不能解决更重要的问题，可以主动调用 [`chaoyue-ambitious`](skills/chaoyue-ambitious/SKILL.md)。它给出更高目标、候选方案和一条可交给 `clarify` 的提示词，不写项目文件，也不实施。不需要额外安装上游 skill。

```text
/chaoyue-ambitious 让运营同事能导出 CSV。这项工作真正需要解决什么问题？
```

候选方案改变原范围时，先决定是否采纳。选定后，可以回复「采纳这个方向，用 `chaoyue-clarify` 继续问清需求」，再按原流程确认规格、拆任务和授权实施。它不是 `chaoyue-run` 的第七步。

## 验收

[`tests/acceptance.md`](tests/acceptance.md) 包含续跑、失败暂停、需求访谈、诊断与 Skill 测试入口、高风险改动的手动试跑。斜杠入口和子代理行为取决于宿主，不能用文件结构检查替代宿主试跑。

维护：修改独立阶段的 `SKILL.md` 或总入口的记录规则和模板后，运行 `sh scripts/sync-skills.sh`，同步各包内的副本；`sh scripts/sync-skills.sh --check` 检查副本是否一致。使用 skill 不需要运行脚本。
