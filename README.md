# event-showcase

单仓库多作业展示：每次作业一个独立目录，根目录 `index.html` 作为作业总目录，GitHub Pages 静态托管。

## 访问入口

- 作业总目录：<https://mxl5352.github.io/event-showcase/>
- 当前作业：<https://mxl5352.github.io/event-showcase/assignments/2026-12-29-event-planner/>

## 目录结构

```text
event-showcase/
├─ index.html                         # 作业总目录
├─ README.md
├─ .nojekyll
├─ assets/                            # 仅首页使用的样式等
├─ assignments/
│  ├─ 2026-12-29-event-planner/
│  │  ├─ index.html                   # 作业展示页
│  │  ├─ plan.docx                    # 可编辑策划案
│  │  └─ README.md
│  └─ YYYY-MM-DD-<slug>/
├─ templates/
│  └─ assignment/
│     └─ README.md                    # 新作业说明模板
└─ scripts/
   └─ new-assignment.ps1              # 新建作业目录脚本
```

## 命名规则

- 目录：`assignments/YYYY-MM-DD-<slug>/`
- 日期在前，按时间排序；`<slug>` 用小写英文和连字符。
- 作业发布后不改名、不移动旧目录，保证链接稳定。
- 展示页统一叫 `index.html`；文档统一叫 `plan.docx`（页面标题可用中文）。

## 新增一次作业

1. 用脚本或手工新建 `assignments/YYYY-MM-DD-<slug>/`。
2. 放入 `index.html`、`plan.docx` 和 `README.md`。
3. 在根目录 `index.html` 的作业列表最上方增加一张作业卡片。
4. 提交并推送到 `main`，等待 GitHub Pages 自动更新。

```powershell
.\scripts\new-assignment.ps1 -Date 2026-12-30 -Slug my-homework
```

## 链接规则

- 作业展示页：`https://mxl5352.github.io/event-showcase/assignments/<目录>/`
- Word 下载：`https://mxl5352.github.io/event-showcase/assignments/<目录>/plan.docx`
- Word 在线预览：`https://view.officeapps.live.com/op/view.aspx?src=<编码后的 plan.docx 地址>`

## 当前作业

| 日期 | 作业 | 展示页 | 文档 |
|---|---|---|---|
| 2026-12-29 | 周末团建活动策划案 | [打开](https://mxl5352.github.io/event-showcase/assignments/2026-12-29-event-planner/) | [preview](https://view.officeapps.live.com/op/view.aspx?src=https%3A%2F%2Fmxl5352.github.io%2Fevent-showcase%2Fassignments%2F2026-12-29-event-planner%2Fplan.docx) |

## 说明

- 作业目录自包含，不跨作业引用素材；
- `assets/` 只服务首页；
- 不修改旧作业目录名和文件名；
- 公开仓库，不要写入未公开的公司信息或个人信息。
