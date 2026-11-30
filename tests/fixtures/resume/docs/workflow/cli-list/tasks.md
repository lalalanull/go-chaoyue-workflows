# 任务：任务清单 CLI 的状态操作

- 方案版本：`P1`，已确认
- 依据规格：`S1`

## T1：新增任务并查看列表

- 交付：CLI 能添加任务并按录入顺序列出。
- 验收：`A1`，`node --test` 已通过。
- 依赖：无
- 实施者：implementation agent A
- 写入范围：`src/list.js`、`test.js`
- 验证者：verification agent A
- 状态：`done`
- 证据：`node --test`，通过 1 项测试，失败 0 项；`src/list.js` 保持插入顺序。
- 阻塞或下一步：无

## T2：完成任务

- 交付：CLI 将指定任务标记为完成，list 能观察到状态。
- 验收：`A2`，运行 `node --test`。
- 依赖：`T1`
- 实施者：未分配
- 写入范围：`src/list.js`、`src/complete.js`、`test.js`
- 验证者：未分配
- 状态：`todo`
- 证据：未运行
- 阻塞或下一步：无

## T3：按状态筛选列表

- 交付：CLI 可只显示已完成或未完成的任务。
- 验收：运行 `node --test`，输出仅包含所选状态的任务。
- 依赖：`T2`
- 实施者：未分配
- 写入范围：`src/filter.js`、`test.js`
- 验证者：未分配
- 状态：`todo`
- 证据：未运行
- 阻塞或下一步：等待 `T2` 完成。
