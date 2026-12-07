# SmartPlanner Bug Register

## Purpose

This register tracks functional, visual, data-quality, and mobile defects with a consistent triage format for review and release planning.

## Severity

| Level | Definition | Example |
| --- | --- | --- |
| S1 Critical | Data loss, security exposure, or all users blocked | API unavailable, authentication bypass |
| S2 Major | Core workflow fails or produces misleading results | Wrong weather location, goal rendered as container |
| S3 Minor | Workflow possible with a workaround | Missing validation, silent retry state |
| S4 Trivial | Cosmetic or low-impact copy issue | Generic generated title |

## Priority

| Level | Definition |
| --- | --- |
| P0 | Immediate fix; release blocker |
| P1 | Fix in current release |
| P2 | Next scheduled release |
| P3 | Backlog; batch with related work |

## Status

`New` → `Triaged` → `In Progress` → `Fixed` → `Verified` → `Closed`

## Register

| ID | Title | Reporter | Found at | Severity | Priority | Status | Component |
| --- | --- | --- | --- | --- | --- | --- | --- |
| BUG-001 | 日视图短事件气泡被标题撑宽，时间比例失真 | Gaozhuoyi | 2026-10-12 09:30 | S3 | P3 | 待修复 | Web / Day |
| BUG-002 | 周视图容器标题被子事件覆盖，无法直接进入容器 | Gaozhuoyi | 2026-10-15 18:30 | S2 | P2 | 待修复 | Web / Week |
| BUG-003 | 关闭设置弹窗会直接丢弃未保存修改 | Gaozhuoyi | 2026-10-19 09:30 | S3 | P3 | 待修复 | Web / Settings |
| BUG-004 | 天气服务不可用时界面静默隐藏 | Gaozhuoyi | 2026-10-22 18:30 | S3 | P3 | 待修复 | Web / Weather |
| BUG-005 | 一句话排期在当天输入过去的星期时间会生成过去日期 | Gaozhuoyi | 2026-10-26 09:30 | S2 | P2 | 已修复 | NLP |
| BUG-006 | 容器边框未覆盖子事件结尾 | Gaozhuoyi | 2026-11-26 10:15 | S2 | P2 | 已修复 | Web / Day |
| BUG-007 | Mobile Quick Add forces an end time onto open-ended goals | Gaozhuoyi | 2026-11-27 10:20 | S2 | P2 | Triaged | Mobile / Quick Add |
| BUG-008 | Mobile week view loses multi-day events after their start day | Gaozhuoyi | 2026-11-28 14:10 | S2 | P2 | Triaged | Mobile / Week |
| BUG-009 | City weather silently falls back to the provincial capital | Gaozhuoyi | 2026-11-29 09:40 | S2 | P1 | In Progress | Weather |
| BUG-010 | Mobile shows a completed goal as a container | Gaozhuoyi | 2026-11-30 16:05 | S2 | P2 | New | Mobile / Detail |
| BUG-011 | Sleep range loses its subject and becomes 新安排 | Gaozhuoyi | 2026-12-01 11:25 | S4 | P3 | Triaged | NLP |
| BUG-012 | Mobile settings accepts invalid finish time and fails only after save | Gaozhuoyi | 2026-12-02 15:30 | S3 | P3 | New | Mobile / Settings |
| BUG-013 | Weather city catalog failure leaves an empty selector with no feedback | Gaozhuoyi | 2026-12-03 10:15 | S3 | P3 | New | Web / Settings |
| BUG-014 | Mobile Today hides weather failures instead of showing a retry state | Gaozhuoyi | 2026-12-04 17:20 | S3 | P3 | New | Mobile / Today |
| BUG-015 | Week view drops a same-day completed goal | Gaozhuoyi | 2026-12-08 00:35 | S3 | P2 | New | Web / Week |

## Documents

- [Test environments](TEST-ENVIRONMENTS.md)
- [Bug template](BUG-TEMPLATE.md)
- [BUG-001](BUG-001.md)
- [BUG-002](BUG-002.md)
- [BUG-003](BUG-003.md)
- [BUG-004](BUG-004.md)
- [BUG-005](BUG-005.md)
- [BUG-006](BUG-006.md)
- [BUG-007](BUG-007.md)
- [BUG-008](BUG-008.md)
- [BUG-009](BUG-009.md)
- [BUG-010](BUG-010.md)
- [BUG-011](BUG-011.md)
- [BUG-012](BUG-012.md)
- [BUG-013](BUG-013.md)
- [BUG-014](BUG-014.md)
- [BUG-015](BUG-015.md)

## Triage process

1. Reproduce on the baseline recorded in `TEST-ENVIRONMENTS.md`.
2. Confirm severity and affected component.
3. Link the code path and one automated or manual test.
4. Assign an owner and target release.
5. Add a regression test before closing.
6. Verify on the same environment and on the current `main`.
