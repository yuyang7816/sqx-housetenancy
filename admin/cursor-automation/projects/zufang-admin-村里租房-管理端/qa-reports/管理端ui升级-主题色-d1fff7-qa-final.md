# 管理端 UI 升级 · 最终质检报告

> **任务**：管理端ui升级 主题色 #d1fff7 · 最终质检  
> **配方**：`yanglao-admin-v1` · Brand `#d1fff7`  
> **工作区**：admin（项目根目录）  
> **审查时间**：2026-07-27  
> **审查方式**：只读代码审查 + `npm run build` 构建验收  

---

## 摘要

| 项 | 结果 |
|----|------|
| **总体结论** | **不通过** |
| **P0** | 2 |
| **P1** | 5 |
| **P2** | 4 |
| **合计开放问题** | 11 |
| **构建门禁** | `npm run build` ✅ exit 0（2026-07-27 21:47） |
| **功能联调** | ⏸ 未执行（需后端 `http://localhost:8080` 手动走查） |

### 已完成项（对照锁定配方）

- **Token / 主题**：`_nf-scaffold-tokens.scss`、`_variables.scss`、`element-#d1fff7` 主题包、Brand/Deep/Lite/PageBg 已对齐。
- **全局按钮策略**：`.site-wrapper .el-button--primary` 透明底 + BrandDeep 描边；登录页 `.nf-login-submit` 实心 Brand。
- **图标链**：`main.js` 在自定义主题之后引入 `element-ui/lib/theme-chalk/icon.css`。
- **Shell 骨架（U3）**：顶栏 56px 白底、三区布局、user-pill、Logo 保留；侧栏白底 + 导航 badge + 脚区、选中 BrandLite + 左 3px Brand 条；collapse 图标直挂、`el-badge` 仅包图标。
- **登录页**：分屏现代布局（B1），字段/接口/跳转逻辑未改，提交钮实心 Brand。
- **Store 默认**：`sidebarLayoutSkin: 'light'`。

### 未达标项（阻断「完成」声明）

- **数据中心 `home.vue`**：仍为旧 `.cards/.box` 网格 + 内联筛选，未落地 hero + 筛选白卡 | KPI 四列 | 双列明细格。
- **全部列表页（40+）**：零页面使用 `nf-list-page` / `nf-page-hero` / `nf-filter-card` / `nf-table-card` 骨架；代表页 `userList.vue` 等仍为 tab 内裸 inline 筛选 + `el-table`。
- **计划文档**：`docs/plans/admin-ui-upgrade-plan.md` 进度表大量标注「未改」，与代码实际状态严重脱节。

---

## 各端检查（admin）

### Token / 全局样式

| 检查项 | 状态 | 说明 |
|--------|------|------|
| Brand `#d1fff7` | ✅ | SCSS + CSS 变量 + Element 主题一致 |
| PageBg `#F4F6FA` | ✅ | `$nf-page-bg` / `--nf-page-bg` |
| 非登录 primary 透明底 | ✅ | `nf-scaffold-shell.css` L263–273 |
| 登录 primary 实心 Brand | ✅ | `login.vue` + shell CSS |
| icon.css 在主题之后 | ✅ | `main.js` L9–10 |
| 表格无整格 Brand 底 | ✅ | 未发现单元格铺 Brand 背景 |

### Shell（顶栏 / 侧栏 / 内容区）

| 检查项 | 状态 | 说明 |
|--------|------|------|
| 顶栏 56px 白底 + 阴影 | ✅ | `nf-scaffold-shell.css` + `_base.scss` |
| Logo 保留 | ✅ | `main-navbar.vue` L11、`login.vue` L6 |
| 用户区 user-pill + flex 居中 | ✅ | 禁止 line-height 假居中已落实 |
| 侧栏白底 + 选中条 | ✅ | `site-sidebar--nf` + `::before` 3px |
| 非整栏 Brand 侧栏 | ✅ | 背景 `#FFFFFF` |
| collapse 图标结构 | ✅ | `main-sidebar-sub-menu.vue` 图标与 span 相邻 |
| 菜单选中路由同步 | ✅ | `main-sidebar.vue` `routeHandle` |
| 侧栏 overflow-x hidden | ✅ | shell CSS |
| tabs margin 双 16 叠空白 | ⚠️ P1 | `main-content.vue` tabs header `margin-bottom:0` 已设；列表页 tab 内结构仍松散 |

### P0 重点页

| 页面 | 状态 | 差距 |
|------|------|------|
| 登录 `/login` | ✅ 通过 | 现代分屏 + 功能零回归 |
| 数据中心 `/home` | ❌ P0 | 无 hero、无 KPI 四列、无双列明细格 |
| 列表代表页 | ❌ P0 | 无 hero→筛白卡→tabs 零距→表白卡 |

### 构建

```
npm run build  →  Build complete.  exit 0
时间：2026-07-27 21:47:27
警告：vendor bundle 体积超标（历史问题，非本批引入）
```

---

## 联调结果

| 场景 | 结果 | 备注 |
|------|------|------|
| 登录 → 菜单 → 首页 | ⏸ 未测 | 需本地 API |
| 侧栏 collapse 图标 | ⏸ 未测 | 代码结构合规，缺浏览器验收 |
| 列表查询/分页/权限 | ⏸ 未测 | 页面 DOM 未改，回归风险低但需 spot check |
| 构建产物 | ✅ 通过 | 见上 |

---

## 分角色反馈

### 高级设计师（designer）

**结论：有风险**

**发现的问题**

- **P0** 数据中心与全部列表页视觉层级仍属旧版，与 `yanglao-admin-v1` 配方不一致。
- **P1** 首页 KPI 区 `.box` padding 44px + margin 15px，间距过松，与 Token 8/12/16 节奏不符。
- **P2** Brand `#d1fff7` 极浅，KPI 数字用 BrandDeep 作强调色在部分白底上对比度偏低。

**需要完善的内容**

1. 按配方重写 `home.vue` 顶区 hero + 右筛选白卡、KPI 四列、下方双列 stat-tile。
2. 选 3 个代表列表页套 `nf-page-hero` → `nf-filter-card` → `nf-table-card` 模板后批量复制。
3. 统一列表页 tab 与内容区间距，避免 tab-pane 内再叠大 margin。

**建议优先级**：P0 首页/列表骨架 — **本次必须改**；间距微调 — 可后续迭代。

---

### 产品经理（pm）

**结论：不通过**

**发现的问题**

- **P0** 需求文档 Phase 4（数据中心）与 Phase 5（列表骨架）实质未交付，仅 Token/Shell/登录完成。
- **P1** `admin-ui-upgrade-plan.md` §6 跟踪表仍写 Shell/登录/首页「未改」，无法作为验收依据。
- **P2** 404、详情/表单页 Phase 6 未启动（计划内可后置，但需在计划中标注）。

**需要完善的内容**

1. 更新计划文档状态：U2 Token ✅、U3 Shell ✅、登录 ✅、home/列表 ❌。
2. 完成 P0 首页与 3 个代表列表后再声明「UI 升级完成」。
3. 补充手动验收清单勾选（登录、home 数据、userList 查询）。

**建议优先级**：P0 需求覆盖 — **本次必须改**；文档同步 — **本次必须改**。

---

### 运营人员（ops）

**结论：有风险**

**发现的问题**

- **P1** 运营高频入口（用户列表、财务中心、房源列表）仍为旧 UI，筛选区与表格混在同一 tab 内，信息层级不利于日常操作。
- **P2** 首页数据中心无法一眼区分「总览 KPI」与「明细分析」，影响运营看数效率。

**需要完善的内容**

1. 优先改造 `userList.vue`、`financeList.vue`、`autonym.vue` 三页。
2. home 页 KPI 四列固定首屏，筛选与明细分区明确。

**建议优先级**：代表列表 — **本次必须改**（随 P0）；其余列表 — 可后续迭代。

---

### 测试人员（tester）

**结论：有风险**

**发现的问题**

- **P0** 配方合规用例未通过：home 布局、列表 hero 骨架全失败。
- **P1** 无功能回归记录；构建通过但 UI 验收标准未覆盖运行时行为。
- **P2** 缺少 `docs/admin-list-checklist.md` 批量列表验收勾选项（计划引用但未验证存在）。

**需要完善的内容**

1. 建立最小回归用例：登录、侧栏选中刷新、home 接口数据、userList 查询/分页。
2. P0 页面改完后对照配方截图或目视 checklist。
3. 记录 `npm run build` 与手动测试结果到计划文档 §7。

**建议优先级**：P0 合规用例 — **本次必须改**；全量回归 — 列表批量改完后执行。

---

### 技术开发工程师（developer）

**结论：有风险**

**发现的问题**

- **P0** `nf-scaffold-shell.css` 已定义列表/hero 类，但 **零 Vue 文件引用**，属于「有 class 无落地」。
- **P1** `_base.scss` 与 `nf-scaffold-shell.css` 双轨：侧栏 `--dark` 样式块仍存在；`site-navbar__brand` 仍保留 `line-height: 56px`  legacy（当前 navbar 已换结构，冲突风险低）。
- **P1** `main-content.vue` 外层 `el-card` 与页面内白卡可能双边框。
- **P2** 任务描述 Vue 3 + Element Plus，实际 Vue 2.5 + Element UI 2.8 + Webpack 4（计划文档已纠正，任务 prompt 未同步）。

**需要完善的内容**

1. 落地 home + 代表列表 template 外层，仅改 template/style，不动 script。
2. 合并/注释 `_base.scss` 中与 nf 重复的 dark 侧栏规则，单一 Token 源。
3. 评估 `main-content.vue` 去 `el-card` 或改 body-style 去双边框。

**建议优先级**：P0 页面落地 — **本次必须改**；样式双轨清理 — 可后续迭代。

---

### AI 应用开发工程师（ai-engineer）

**结论：有风险**

**发现的问题**

- **P1** 计划文档 §6.5 写「已改 0」，导致后续 Agent 误判进度、重复或跳过任务。
- **P1** U1/U2/U3 任务拆分清晰，但缺少「列表批量改」的自动化验收 grep（如 `nf-list-page` 计数）。
- **P2** 任务 prompt 技术栈与实际不符，增加 Agent 误改风险。

**需要完善的内容**

1. 质检门禁增加：`grep nf-page-hero src/views | wc` ≥ 3（代表页）且 home 含 `nf-page-hero` 或等价 hero class。
2. 每阶段完成后强制更新 `admin-ui-upgrade-plan.md` 状态列。
3. 在 dev-environment 填写实际 Node 版本，避免环境假设。

**建议优先级**：计划同步 — **本次必须改**；grep 门禁 — 可后续迭代。

---

### 需求分析师（analyst）

**结论：不通过**

**发现的问题**

- **P0** 实现与 `yanglao-admin-v1` 配方偏差：数据中心骨架、列表骨架两项硬性要求未满足。
- **P1** 计划 §2.2「Shell 现状 vs 配方」描述仍为改造前状态，与当前代码不符。
- **P2** 无设计图场景下应以锁定配方为准；登录页已按 B1 分屏落地，符合附录 A。

**需要完善的内容**

1. 刷新计划文档 §2 现状扫描与 §6 跟踪表，与仓库 HEAD 一致。
2. 明确剩余工作量：1 首页 + 40+ 列表 + 404/详情轻量适配。
3. 二次核验清单：home hero、列表 3 代表页、build、手动登录。

**建议优先级**：P0 配方追溯 — **本次必须改**；文档刷新 — **本次必须改**。

---

## 待办清单

- [ ] [P0] admin - 重写 `src/views/common/home.vue` 为 hero + 筛选白卡 | KPI 四列 | 双列明细格（接口/字段不动）
- [ ] [P0] admin - 代表列表页 `userList.vue`、`financeList.vue`、`autonym.vue` 套 `nf-page-hero` → `nf-filter-card` → `nf-table-card` 骨架
- [ ] [P1] admin - 同步更新 `docs/plans/admin-ui-upgrade-plan.md` §2/§6 状态（Shell/登录已改，home/列表未改）
- [ ] [P1] admin - 手动回归：登录、侧栏 collapse、home 数据加载、userList 查询分页（需 API）
- [ ] [P1] admin - 评估 `main-content.vue` 外层 `el-card` 与列表白卡双边框问题
- [ ] [P1] admin - 清理 `_base.scss` 遗留 dark 侧栏样式与 nf-shell 冲突
- [ ] [P1] admin - 批量改造 §6.3 其余列表页（复制代表页模板）
- [ ] [P2] admin - 轻量适配 `404.vue` PageBg + Brand 点缀
- [ ] [P2] admin - 复核 BrandDeep 在 KPI/链接上的对比度，必要时改用 `$nf-text-primary` 作数字色
- [ ] [P2] admin - 补充 `docs/dev-environment.md` Node 版本实测值
- [ ] [P2] admin - 详情/表单页 Phase 6 外层 PageBg + 白卡（低优先级）

---

## 二次核验清单（通过前必勾）

- [x] Token / 主题色 Brand `#d1fff7` 全局生效
- [x] Shell：白顶栏 + 白侧栏 + 选中条 + user-pill + Logo + collapse 结构
- [x] 登录：现代形态 + 字段逻辑 + 实心 Brand 提交钮
- [ ] 数据中心：hero + KPI 四列 + 双列明细
- [ ] 列表：hero → 筛白卡 → tabs 零外距 → 表白卡（≥3 代表页）
- [x] 无 site-wrapper 全局 primary 实底
- [x] icon.css 在自定义主题之后
- [x] `npm run build` 通过
- [ ] 功能零回归手动走查

**当前勾选：5/9 → 不得声明 UI 升级已完成。**

---

## 附录 · 关键证据路径

| 项 | 路径 |
|----|------|
| Token | `src/assets/scss/_nf-scaffold-tokens.scss` |
| Shell CSS | `src/assets/scss/nf-scaffold-shell.css` |
| 顶栏 | `src/views/main-navbar.vue` |
| 侧栏 | `src/views/main-sidebar.vue` |
| 登录 | `src/views/common/login.vue` |
| 首页（未达标） | `src/views/common/home.vue` |
| 列表（未达标） | `src/views/user/userList.vue` |
| 图标链 | `src/main.js` L9–10 |
| 计划 | `docs/plans/admin-ui-upgrade-plan.md` |
