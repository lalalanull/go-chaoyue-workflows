# go-chaoyue-workflows

面向真实开发工作的中文 Agent Skills。它从一套开发流程起步，现按实际项目经验持续调整，逐步加入代码诊断、改动影响分析和 Skill 试跑等个人工作方法。

## Skills

### 管理开发任务

需要完整流程时，可以从 [`chaoyue-setup`](skills/workflow/chaoyue-setup/SKILL.md) 开始，再按情况使用 [`chaoyue-clarify`](skills/workflow/chaoyue-clarify/SKILL.md)、[`chaoyue-spec`](skills/workflow/chaoyue-spec/SKILL.md)、[`chaoyue-plan`](skills/workflow/chaoyue-plan/SKILL.md)、[`chaoyue-dev`](skills/workflow/chaoyue-dev/SKILL.md) 和 [`chaoyue-retro`](skills/workflow/chaoyue-retro/SKILL.md)。每个入口也能单独使用。`chaoyue-run` 可以串联流程，`chaoyue-status` 查看记录，`chaoyue-resume` 从记录继续。它们都在 `skills/workflow/`。

这组入口把决定、验收条件、任务状态和验证结果写入项目的 `docs/workflow/<事项名>/`。`workflow.md` 记录决定与验收，`tasks.md` 记录任务和验证。`chaoyue-dev` 可将实施与独立验证分开；具体能力取决于宿主是否支持子代理。

### 理解、诊断和评估

| Skill | 用途 |
| --- | --- |
| [`chaoyue-how`](skills/analysis/chaoyue-how/SKILL.md) | 沿代码入口追踪当前行为。 |
| [`chaoyue-why`](skills/analysis/chaoyue-why/SKILL.md) | 查项目记录和 Git 历史，解释设计原因。 |
| [`chaoyue-debug`](skills/analysis/chaoyue-debug/SKILL.md) | 先复现问题，再用证据定位原因。 |
| [`chaoyue-impact`](skills/analysis/chaoyue-impact/SKILL.md) | 查找调用方，验证关键兼容性假设。 |

这类入口只在你点名时运行，默认只读，不会自动开始实施。需要检查自然触发时，应在新会话中测试并确认宿主实际调用了目标 Skill。

### 方案探索与 Skill 评估

| Skill | 用途 |
| --- | --- |
| [`chaoyue-ambitious`](skills/review/chaoyue-ambitious/SKILL.md) | 重新审视目标，提出可选择的方向，并交给需求澄清继续处理。 |
| [`chaoyue-views`](skills/review/chaoyue-views/SKILL.md) | 用多个视角讨论方案，供你判断取舍。 |
| [`chaoyue-skill-test`](skills/review/chaoyue-skill-test/SKILL.md) | 用真实输入试跑 Skill，再根据你的反馈确认问题。 |

### 数据查询能力开发

| Skill | 用途 |
| --- | --- |
| [`chaoyue-text-sql`](skills/data/chaoyue-text-sql/SKILL.md) | 开发或评审自然语言查询能力：在受控查询和受限 SQL 生成之间选型，并按业务口径、安全边界和实际结果验收。 |

## 安装

使用 [Skills CLI](https://github.com/vercel-labs/skills) 安装全部入口：

```sh
npx skills@latest add lalalanull/go-chaoyue-workflows
```

安装前查看名称，或只选需要的入口：

```sh
npx skills@latest add lalalanull/go-chaoyue-workflows --list
npx skills@latest add lalalanull/go-chaoyue-workflows --skill chaoyue-debug chaoyue-impact
```

加 `-g` 可安装到用户目录，加 `-a opencode` 可指定工具。也可以下载仓库，把 `skills/<分类>/<Skill目录>/` 下所需 Skill 的整个目录复制到工具对应的 skills 目录；不要只复制 `SKILL.md`，有些 Skill 还依赖引用文件。

常见目录：Claude Code 使用 `~/.claude/skills/`，Codex 使用 `~/.agents/skills/`，OpenCode 使用 `~/.config/opencode/skills/`。Magpie 用户可在 Library 导入后同步到目标工具。

## 开始使用

在目标项目中打开会话，点名要用的 Skill 并说明任务。例如：

```text
/chaoyue-debug 导出的 CSV 偶尔为空，先定位原因，不改代码。
/chaoyue-impact 如果把订单编号列改名，哪些使用方会受影响？
/chaoyue-skill-test 帮我看看 chaoyue-clarify 的效果。我会给你几个真实问题。
按 chaoyue-text-sql 的规范，为这个项目增加自然语言查询已发布业务指标的能力。
```

Codex 可用 `$chaoyue-debug` 这类调用方式。OpenCode 会按其 Skills 机制加载入口，不一定把每个 Skill 注册为 `/` 命令。其他宿主的调用方式请以工具文档为准。

## 验收与维护

`tests/acceptance.md` 记录需要真实宿主试跑的行为，包括 Skill 调用、续跑、失败暂停和子代理验证。文件检查不能代替宿主试跑。

修改阶段 Skill 或总入口使用的记录模板后，运行 `sh scripts/sync-skills.sh` 更新副本，再运行 `sh scripts/sync-skills.sh --check` 检查同步状态。使用 Skill 不需要运行这两个命令。
