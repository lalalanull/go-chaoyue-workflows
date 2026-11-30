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

## 第一次用

在实际项目目录打开会话。下面是支持斜杠调用 skill 的工具（如 Claude Code）的写法。Codex 用 `$go-chaoyue-setup`；OpenCode 不把所有 skill 自动注册为 `/` 命令，可点名要求加载 `go-chaoyue-setup`。其他阶段同理。

```text
/go-chaoyue-setup 初始化这个项目。
/go-chaoyue-clarify 帮我弄清 CSV 导出的范围。
/go-chaoyue-spec 把已确认的决定写成可验收规格。
/go-chaoyue-plan 只把 docs/export-spec.md 拆成任务，先不改代码。
/go-chaoyue-implement 实施已授权任务。
/go-chaoyue-retro 复盘刚完成的事项。
/go-chaoyue-status 查看 CSV 导出进度。
/go-chaoyue-resume 继续 CSV 导出。
```

可选的 `/go-chaoyue-workflows run` 会串起六步，并在关键决定、规格确认、方案确认和实施授权处停下来。你可以在看过方案后说「按这个方案实施」，或者只授权先做一项。阶段 skill 只做命名的那一步；换会话后，可用 `go-chaoyue-resume` 从项目记录继续。工具没有子代理能力时，实施先停下，等你明确同意才走单代理例外。

没有 `AGENTS.md` 时，`setup` 才会创建。真正开始做事项后，进度保存在项目的 `docs/workflow/<事项名>/` 下。`workflow.md` 写决定、验收和确认，`tasks.md` 写任务状态与验证结果。

## 阶段名称

中间一列是推荐展示名，最后一列是备选展示名；左边的 `go-chaoyue-*` 才是实际可独立安装和调用的 skill ID。

| 入口 | 推荐名 | 备选名 |
| --- | --- | --- |
| `go-chaoyue-setup` | `start-project` 项目起步 | `scan-project`、`init-project` |
| `go-chaoyue-clarify` | `clarify-needs` 问清需求 | `ask-one`、`check-assumptions` |
| `go-chaoyue-spec` | `write-spec` 写验收规格 | `define-done`、`shape-spec` |
| `go-chaoyue-plan` | `slice-work` 拆可演示任务 | `plan-slices`、`map-tasks` |
| `go-chaoyue-implement` | `build-and-prove` 做完并验收 | `implement-task`、`verify-each` |
| `go-chaoyue-retro` | `prevent-repeat` 复盘防重犯 | `review-lessons`、`run-retro` |
| `go-chaoyue-perspectives` | 选人物启发的多视角评审 | `design-debate`、`decision-panel` |

`go-chaoyue-status`（只读检查）和 `go-chaoyue-resume`（从磁盘续跑）也可独立安装。

## 可选：多视角对话

卡在范围或方案取舍时，可以先暂停当前阶段，调用独立的 `go-chaoyue-perspectives`。它不是第七步，不召集评审也能走完流程。

```text
/go-chaoyue-perspectives 用乔布斯、马斯克两个视角聊聊：首版 CSV 导出要不要加字段配置？
```

可以选择乔布斯、马斯克、芒格、贝索斯、新手视角，或混评。每个视角聚焦不同问题，混评会把实质分歧摆出来，给一个可验证的下一步。受公开材料启发的模拟，不代表人物本人；默认只讨论，不改规格或代码，决定仍由你确认。设计参考 [女娲 · nuwa-skill](https://github.com/alchaincyf/nuwa-skill)，不需要额外安装它。

## 验收

`tests/acceptance.md` 有两条手动试跑：新会话只靠项目记录续跑，以及验收失败时不启动依赖任务。斜杠入口和子代理行为取决于宿主，不能用文件结构检查替代宿主试跑。

维护：修改独立阶段的 `SKILL.md` 或总入口的记录规则和模板后，运行 `sh scripts/sync-skills.sh`，同步各包内的副本；`sh scripts/sync-skills.sh --check` 检查副本是否一致。使用 skill 不需要运行脚本。
