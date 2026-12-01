# 管理端 UI 升级计划 · yanglao-admin-v1

> **状态：U2 主题色已落地（Phase 1 部分完成）** — Shell/列表待后续阶段  
> **配方 ID**：`yanglao-admin-v1`  
> **Brand**：`#d1fff7`（Deep `#9effee` · Lite `#f9fffe`）  
> **工作目录**：项目根目录（管理端 admin）  
> **API**：`http://localhost:8080`  
> **最后更新**：2026-07-27（U2 · 管理端ui升级-主题色-d1fff7-03-theme）

---

## 0. 任务定性

| 项 | 说明 |
|----|------|
| 范围 | **仅 UI**：视觉 / 布局 / 主题色 / 组件皮肤 |
| 禁止 | 升级 Node / Vue / Webpack / Element UI 版本；改接口 / 路由 / 权限 / 表格列 / 表单字段 / 按钮行为 |
| 规格优先级 | **有设计图 → 按图**；**无设计图 → Shell / 数据中心 / 列表按锁定配方**；登录页形态开放（现代好看 + 功能零回归） |
| 可变项 | Brand 色值 + 登录页布局形态 |
| 锁定项 | 侧栏选中条方案、列表 hero→筛→表骨架、数据中心 KPI 骨架、壳尺寸 |

---

## 1. 环境核对

### 1.1 实际技术栈（以代码为准）

| 项 | 实际版本 | 备注 |
|----|----------|------|
| Vue | 2.5.16 | Options API，非 Vue 3 script setup |
| 构建 | Webpack 4 + webpack-dev-server 3 | 非 Vite |
| UI 库 | Element UI 2.8.2 | 非 Element Plus |
| 样式 | SCSS + 部分 CSS | `src/assets/scss/` |
| Node | ≥ 18.13.0（package.json engines） | 禁止升级大版本 |

> 实施时按 **现有 Vue 2 + Element UI** 写法改造，不做框架迁移。

### 1.2 基线编译门禁

| 检查项 | 状态 | 说明 |
|--------|------|------|
| `npm install` | ✅ 已通过 | node_modules 已就绪 |
| `npm run build` | ✅ 已通过 | 2026-07-27 U2 验收 exit 0 |
| 功能回归 | ⏸ 待测 | UI 改造完成后手动走登录 / 首页 / 代表列表 |

**门禁顺序**：`npm install` → `npm run build` 通过 → 再按本计划分批改 UI。

### 1.3 环境清单

- [ ] 已阅读 `docs/dev-environment.md`
- [ ] 本机 Node 版本满足 `package.json` engines
- [ ] 后端 API `http://localhost:8080` 可联调（登录 / 菜单 / 首页数据）
- [ ] 禁止执行 `npx playwright install`；无 Playwright 时跳过截图验收

---

## 2. 现状扫描（2026-07-27）

### 2.1 已有脚手架（U2 主题色已对齐）

| 文件 | 状态 | 说明 |
|------|------|------|
| `src/assets/scss/_nf-scaffold-tokens.scss` | ✅ U2 已改 | Brand/Deep/Lite/PageBg/Text Token 与 `:root` CSS 变量已对齐 |
| `src/assets/scss/nf-scaffold-shell.css` | ✅ U2 已改 | 侧栏选中、按钮策略、开关/链接/旧蓝覆盖已落地 |
| `src/assets/scss/_variables.scss` | ✅ U2 已改 | `$--color-primary` 引用 `$nf-brand` |
| `src/assets/scss/_base.scss` | ✅ U2 部分 | 链接色/深色侧栏 active 已刷 BrandDeep；Shell 骨架待 U3 |
| `src/element-ui-theme/index.js` | ✅ U2 已改 | 切换 `element-#d1fff7/index.css`，icon.css 链保留 |
| `src/element-ui-theme/element-#d1fff7/` | ✅ U2 新增 | Brand 主题包，primary = `#d1fff7` |
| `src/store/modules/common.js` | ✅ 已改 | `sidebarLayoutSkin: 'light'` |

### 2.2 Shell 现状 vs 配方目标

| 配方要求 | 现状 | 差距 |
|----------|------|------|
| 顶栏 56px 白底 + navbar 阴影 | 50px 实色顶栏（`$navbar--background-color`） | 高度、配色、分区结构均需改 |
| 顶栏左 logo+标题 / 中页面上下文 / 右 user-pill | 左标题区 + 右 dropdown 文字链 | 缺居中上下文 badge；用户区非 user-pill 两行结构 |
| 侧栏 230px 白底 + 左 3px Brand 选中条 | 230px **深色**侧栏（`site-sidebar--dark`） | 整栏换肤 + 选中态 DOM/CSS |
| 侧栏头/脚（导航 badge + 管理系统脚） | 无头脚区 | 需补 DOM |
| PageBg `#F4F6FA` | `#f1f4f5` | Token 统一 |
| 非登录 primary 透明底 + Brand 字 | 实色 primary（Element 蓝） | 全局按钮策略 + shell CSS |

### 2.3 重点页现状

| 页面 | 文件 | 现状 | 目标 |
|------|------|------|------|
| 登录 P0 | `src/views/common/login.vue` | ✅ 已改 · B1 分屏：Brand 品牌区 + 白卡表单，装饰圆/聚焦态/实心 Brand 提交钮 | 现代形态（双栏/单卡/分屏均可），字段与接口零回归，提交钮实心 Brand |
| 数据中心 P0 | `src/views/common/home.vue` | ✅ 已改 · hero+筛选白卡 / KPI 四列 / tabs 双列明细格 | hero + 右筛选白卡 / KPI 四列 / 双列明细 |
| 列表代表 | `src/views/user/userList.vue` 等 | 内联筛选项 + 裸 `el-table` | hero → 筛选白卡 → 表格白卡 |
| 404 | `src/views/common/404.vue` | ✅ 已改 · PageBg 居中白卡 + badge + Brand 底条 + 透明 primary | 轻量适配 PageBg + Brand 点缀 |

### 2.4 路由与页面统计

- 路由扫描：**51** 个页面/路由（见 §6 跟踪表）
- 含 `el-table` 的列表页：约 **40+**
- 详情/表单/特殊页：约 **10+**（套 PageBg 与间距即可，不强制 hero 骨架）

---

## 3. Design Tokens（必须写入 variables / :root）

| Token | 值 | SCSS 变量 |
|-------|-----|-----------|
| Brand | `#d1fff7` | `$nf-brand` |
| BrandDeep | `#9effee` | `$nf-brand-deep` |
| BrandLite | `#f9fffe` | `$nf-brand-lite` |
| PageBg | `#F4F6FA` | `$nf-page-bg` |
| SidebarBg / Alt | `#FFFFFF` / `#F7F8FA` | `$nf-sidebar-bg` / `$nf-sidebar-bg-alt` |
| NavbarBg / CardBg | `#FFFFFF` / `#FFFFFF` | `$nf-navbar-bg` / `$nf-card-bg` |
| Border | `#E8EAED` | `$nf-border` |
| Text / Regular / Sub | `#1A2433` / `#303133` / `#909399` | `$nf-text-*` |
| 间距 | 8 / 12 / 16 / 20 / 24 px | `$nf-space-*` |
| 圆角 | 6 / 8 / 10 px | `$nf-radius-*` |
| 阴影 card | `0 1px 4px rgba(0,0,0,.06)` | `$nf-shadow-card` |
| 阴影 navbar | `0 1px 0 rgba(0,0,0,.06)` | `$nf-shadow-navbar` |
| 顶栏高 | 56px | — |
| 侧栏宽 | 230px（收起 64px） | — |

**Element 主题同步**：

1. 将 `$--color-primary` 与 Brand 对齐（或通过 gulp 主题生成 `#d1fff7` 色板）
2. `element-ui-theme/index.js` 切换对应主题 CSS
3. `element-ui-theme/.../index.css` **之后**确保 icon 可用（项目已通过 `element-ui` 全量注册 `Icon` 组件，保持现有引入链）

---

## 4. 实施阶段

### Phase 0 · 基线门禁（必须先完成）

| # | 任务 | 涉及文件 | 验收 |
|---|------|----------|------|
| 0.1 | `npm install` 恢复依赖 | `package.json` | 无 MODULE_NOT_FOUND |
| 0.2 | `npm run build` 通过 | `build/` | exit 0 |
| 0.3 | 记录改造前 build 基线 | 本文档 | 门禁勾选 |

### Phase 1 · Token 与全局样式（P0 前置）— U2 主题色 ✅

| # | 任务 | 涉及文件 | 验收 | 状态 |
|---|------|----------|------|------|
| 1.1 | 统一 `_variables.scss` 与 `_nf-scaffold-tokens.scss`，消除旧色 `#304156` | `_variables.scss`, `_nf-scaffold-tokens.scss` | `$--color-primary` = Brand | ✅ U2 |
| 1.2 | 扩展 `nf-scaffold-shell.css`：链接/tabs/旧蓝（inline + `.text_color`/`.box_num` scoped）/上传框/子菜单 active 覆盖、开关选中 | `nf-scaffold-shell.css` | 对照配方 §1 | ✅ U2 |
| 1.3 | 重写 `_base.scss` 中链接色与 dark 侧栏 active | `_base.scss` | BrandDeep 链接 | ✅ U2 部分 |
| 1.4 | Element 主题切 Brand `#d1fff7` | `element-ui-theme/`, `index.js` | primary 视觉 = Brand | ✅ U2 |
| 1.5 | `store` 默认 `sidebarLayoutSkin` 改浅色方案 | `store/modules/common.js` | 新装无 dark 侧栏 | ✅ |
| 1.6 | 全局 primary 按钮策略：`.site-wrapper` 内透明底；登录实心 | `nf-scaffold-shell.css` | 禁止全局实底 primary | ✅ U2 |

### Phase 2 · Shell 定型（U3 · 一次改完禁止反复）

| # | 任务 | 涉及文件 | 验收 |
|---|------|----------|------|
| 2.1 | 顶栏三区：折叠钮 / 页面上下文（Brand badge + 标题）/ user-pill | `main-navbar.vue`, `_base.scss` | flex 垂直居中，禁止 `line-height:56px` 假居中 |
| 2.2 | Logo 保留：`site-navbar__brand` 图+标题路径不动 | `main-navbar.vue` | logo 仍在 |
| 2.3 | 侧栏头区「导航」BrandLite badge + 脚区圆点「管理系统」 | `main-sidebar.vue` | 折叠时脚区隐藏文字 |
| 2.4 | 菜单选中：Brand 字 + BrandLite 底 + 左 3px `::before` | `main-sidebar.vue`, `nf-scaffold-shell.css` | 唯一选中方案 |
| 2.5 | 菜单 DOM：图标 + 相邻 span；`el-badge` 仅包图标 | `main-sidebar-sub-menu.vue` | collapse 后图标可见 |
| 2.6 | 内容区 PageBg；左边距随侧栏 230/64 | `main-content.vue`, `_base.scss` | 顶栏 56px 下内容不遮挡 |
| 2.7 | Tab 栏与内容区间距：tabs 贴表格卡 `margin-bottom:0` | `main-content.vue`, 列表页 | 无双重 16px 空白 |

### Phase 3 · 登录页（P0 · 形态开放）

| # | 任务 | 涉及文件 | 验收 |
|---|------|----------|------|
| 3.1 | 选定现代布局（建议：左 Brand 品牌区 + 右表单卡，或全幅浅底居中高级卡片） | `login.vue` | 观感现代，非仅换色 |
| 3.2 | 保留字段：账号 / 密码 / 验证码 / 提交 / enter 提交 | `login.vue` | 校验与接口不变 |
| 3.3 | 保留 `entryName`、验证码刷新、`getRouter` 跳转逻辑 | `login.vue` | 登录成功仍进 home |
| 3.4 | 提交钮 `.login-page .el-button--primary` 实心 Brand | `login.vue`, shell CSS | 与内页 primary 区分 |
| 3.5 | 保留原有 logo（若有）；不删 `login_bg` 资源路径除非替换为 Token 氛围底 | `login.vue`, `assets/img/` | 功能零回归 |

### Phase 4 · 数据中心 / 首页（P0）

| # | 任务 | 涉及文件 | 验收 |
|---|------|----------|------|
| 4.1 | 顶区：左 hero（badge「数据中心」+ 标题 + 说明 + 底 Brand 细条）\| 右筛选白卡 | `home.vue` | 布局对照配方 §3 |
| 4.2 | KPI 四列：图标块 + 标签次要色 + 大号数字（数字可用 Brand） | `home.vue` | 现有 8 项指标字段不动 |
| 4.3 | 下方双列明细：`stat-tile` 网格 + 白卡细边轻阴影 | `home.vue` | tabs / 图表区只改壳 |
| 4.4 | 接口与 `tableData` / 筛选 `@change` 逻辑不动 | `home.vue` | 数据正确 |

### Phase 5 · 列表页批量套骨架

**统一模板结构**（每个列表页仅改 template 外层 + style，不动 script 业务逻辑）：

```html
<div class="nf-list-page">
  <div class="nf-page-hero">… badge + 标题 + 说明 + Brand 底条 …</div>
  <div class="nf-filter-card">
    <div class="nf-filter-card__head">筛选条件</div>
    <div class="nf-filter-card__body"><!-- 原有 inline 表单 --></div>
  </div>
  <!-- 若有 tabs：紧贴 nf-table-card，margin-bottom:0 -->
  <div class="nf-table-card"><!-- 原有 el-table + pagination --></div>
</div>
```

| # | 任务 | 验收 |
|---|------|------|
| 5.1 | 先做 3 个代表页：`userList` / `autonym` / `financeList` | 骨架达标后可复制 |
| 5.2 | 批量改造 §6 中「列表」类页面 | hero→筛→表齐全 |
| 5.3 | 表头浅灰、单元格白底；手机号/邀请码 **禁止**整格 Brand 涂色 | 保留现有 span 色或链接色 |
| 5.4 | 主操作实体 `el-button`；查询/重置仍 type=primary 但走透明底策略 | 非文字链 |

### Phase 6 · 详情 / 表单 / 特殊页

| 类型 | 策略 | 页面示例 |
|------|------|----------|
| 详情页 | PageBg + 白卡分区 + 返回区，不改字段布局逻辑 | `userDetail`, `missionDetails`, `integralDetail` |
| 表单页 | 白卡表单容器 + 统一间距 | `missionAdd`, `missionRedact`, `updatePasswordRm` |
| 聊天/富文本 | 仅外层 PageBg 与边距 | `vueMchat`, `chatRecord` |
| 404 | 轻量 Brand 点缀 | `404.vue` |

### Phase 7 · 验收与回归

| # | 项 | 标准 |
|---|-----|------|
| 7.1 | 配方合规 | Token / 壳尺寸 / 侧栏选中条 / 列表骨架 / 数据中心骨架 |
| 7.2 | Brand 全局 | `#d1fff7`，禁止回退旧色 |
| 7.3 | Logo | 顶栏 logo 路径与展示保留 |
| 7.4 | Collapse | 收起 64px 后菜单图标仍在 |
| 7.5 | 顶栏用户区 | flex 垂直居中，非 line-height 撑高 |
| 7.6 | 功能零回归 | 登录 / 菜单 / 列表查询 / 分页 / 权限按钮 |
| 7.7 | 构建 | `npm run build` 通过 |
| 7.8 | 截图 | 有 Playwright 则截登录+首页+代表列表；无则跳过 |

**不合格判定**：只改 `--el-color-primary`、整栏 Brand 侧栏、登录仅换色、列表无 hero 骨架、删掉 logo、collapse 无图标。

---

## 5. 模块拆分与任务归属

| 模块 | 端 | 目录 | 单元测试 | 验收命令 |
|------|-----|------|----------|----------|
| Token / 全局样式 | admin | `src/assets/scss/`, `src/element-ui-theme/` | — | `npm run build` |
| Shell 布局 | admin | `src/views/main*.vue`, `src/store/` | — | 手动：侧栏/顶栏/collapse |
| 登录 P0 | admin | `src/views/common/login.vue` | — | 手动：登录流程 |
| 数据中心 P0 | admin | `src/views/common/home.vue` | — | 手动：KPI 数据加载 |
| 列表骨架 | admin | `src/views/**/**List*.vue` 等 | — | `docs/admin-list-checklist.md` |
| 详情/表单 | admin | `src/views/**/*Detail*.vue` 等 | — | 手动 spot check |

---

## 6. 页面改造跟踪表

> 状态：**未改** | **进行中** | **已改**

### 6.1 基础设施

| 页面/模块 | 路由 | 文件 | 类型 | 优先级 | 状态 |
|-----------|------|------|------|--------|------|
| Design Tokens | — | `src/assets/scss/_nf-scaffold-tokens.scss` | Token | P0 | ✅ U2 |
| Shell 皮肤 CSS | — | `src/assets/scss/nf-scaffold-shell.css` | Token | P0 | ✅ U2 |
| 站点变量 | — | `src/assets/scss/_variables.scss` | Token | P0 | ✅ U2 |
| 布局基座 | — | `src/assets/scss/_base.scss` | Shell | P0 | U2 部分 |
| Element 主题 | — | `src/element-ui-theme/index.js` | Token | P0 | ✅ U2 |
| 主布局 | `/` | `src/views/main.vue` | Shell | P0 | 已改 |
| 顶栏 | — | `src/views/main-navbar.vue` | Shell | P0 | 未改 |
| 侧栏 | — | `src/views/main-sidebar.vue` | Shell | P0 | 未改 |
| 侧栏子菜单 | — | `src/views/main-sidebar-sub-menu.vue` | Shell | P0 | 未改 |
| 内容区 | — | `src/views/main-content.vue` | Shell | P0 | 未改 |
| 全局 Store 皮肤默认 | — | `src/store/modules/common.js` | Shell | P0 | ✅ |

### 6.2 P0 重点页

| 页面 | 路由 | 文件 | 类型 | 状态 |
|------|------|------|------|------|
| 登录 | `/login` | `src/views/common/login.vue` | 登录 | 已改 |
| 数据中心 / 首页 | `/home` | `src/views/common/home.vue` | 数据中心 | 已改 |

### 6.3 列表页（hero → 筛 → 表）

| 页面 | 路由 | 文件 | 状态 |
|------|------|------|------|
| 用户列表 | `/userList` | `src/views/user/userList.vue` | 已改 |
| 配置列表 | `/allocationList` | `src/views/allocation/allocationList.vue` | 已改 |
| 财务中心 | `/financeList` | `src/views/finance/financeList.vue` | 已改 |
| 消息中心 | `/message` | `src/views/message/message.vue` | 已改 |
| 任务配置 | `/taskConfig` | `src/views/taskConfig/taskConfig.vue` | 已改 |
| 首页装修 | `/bannerList` | `src/views/banner/bannerList.vue` | 已改 |
| 陪玩列表 | `/mission` | `src/views/mission/mission.vue` | 已改 |
| 系统任务 | `/system` | `src/views/mission/system.vue` | 已改 |
| 活动派送 | `/missionsye` | `src/views/sysmission/missionsye.vue` | 已改 |
| 帮助中心 | `/materialsList` | `src/views/materials/materialsList.vue` | 已改 |
| 首页装修(二) | `/fitmentList` | `src/views/fitment/fitmentList.vue` | 已改 |
| 积分推送 | `/integral` | `src/views/integral/integral.vue` | 已改 |
| 片区列表 | `/campus` | `src/views/campus/campus.vue` | 已改 |
| 房源列表 | `/autonym` | `src/views/autonym/autonym.vue` | 已改 |
| 筛选配置 | `/locality` | `src/views/locality/locality.vue` | 已改 |
| 素材链接 | `/materialLink` | `src/views/locality/materialLink.vue` | 已改 |
| 订单中心 | `/orderCenter` | `src/views/orderCenter/orderCenter.vue` | 已改 |
| 会员配置 | `/memberDetails` | `src/views/members/memberDetails.vue` | 已改 |
| 会员特权 | `/vipPrivilege` | `src/views/user/vipPrivilege.vue` | 已改 |
| 升级配置 | `/app` | `src/views/app/app.vue` | 已改 |
| 聊天记录 | `/chatRecord` | `src/views/chatRecord/chatRecord.vue` | 已改 |
| 话题论坛 | `/topicForum` | `src/views/topicForum/topicForum.vue` | 已改 |
| 公告列表 | `/dynamic` | `src/views/topicForum/dynamic.vue` | 已改 |
| 美食列表 | `/deliciousFood` | `src/views/topicForum/deliciousFood.vue` | 已改 |
| 美食金句 | `/deliciousFoodGourmet` | `src/views/topicForum/deliciousFoodGourmet.vue` | 已改 |
| 美食记录 | `/foodRecord` | `src/views/topicForum/foodRecord.vue` | 已改 |
| 会员配置(券) | `/coupon` | `src/views/campus/coupon.vue` | 已改 |
| 优惠券赠送列表 | `/couponList` | `src/views/campus/couponList.vue` | 已改 |
| 盲盒管理 | `/collectionList` | `src/views/locality/collectionList.vue` | 已改 |
| 铸造管理 | `/casting` | `src/views/selfSupport/casting.vue` | 已改 |
| 认证审核 | `/authentication` | `src/views/authentication/authentication.vue` | 已改 |
| 区域管理 | `/region` | `src/views/authentication/region.vue` | 已改 |
| 房屋管理 | `/shopManage` | `src/views/shopManage/shopManage.vue` | 已改 |
| 投诉中心 | `/missionComplain` | `src/views/mission/missionComplain.vue` | 已改 |
| 注销信息 | `/messageZx` | `src/views/message/messageZx.vue` | 已改 |
| 订单列表 | `/exchangeList` | `src/views/integral/exchangeList.vue` | 已改 |
| 问答配置 | `/concernedMessage` | `src/views/message/concernedMessage.vue` | 已改 |
| 推广申请 | `/merchantEnter` | `src/views/message/merchantEnter.vue` | 已改 |
| 用户中心(RM) | `/userListRm` | `src/views/regionalManager/userList.vue` | 已改 |

### 6.4 详情 / 表单 / 特殊页

| 页面 | 路由 | 文件 | 类型 | 状态 |
|------|------|------|------|------|
| 404 | `/404` | `src/views/common/404.vue` | 静态 | ✅ 已改 |
| 发布任务 | `/missionAdd` | `src/views/mission/missionAdd.vue` | 表单 | 已改 |
| 修改任务 | `/missionRedact` | `src/views/sysmission/missionRedact.vue` | 表单 | 已改 |
| 用户详情 | `/userDetail` | `src/views/user/userDetail.vue` | 详情 | 已改 |
| 用户详情(二) | `/userDetail1` | `src/views/user/userDetail1.vue` | 详情 | 已改 |
| 任务详情 | `/missionDetails` | `src/views/mission/missionDetails.vue` | 详情 | 已改 |
| 活动详情 | `/integralDetail` | `src/views/integral/integralDetail.vue` | 详情 | 已改 |
| 聊天会话 | `/vueMchat` | `src/views/vueMchat/vueMchat.vue` | 特殊 | 已改 |
| 修改密码(RM) | `/updatePasswordRm` | `src/views/regionalManager/updatePassword.vue` | 表单 | 已改 |
| 主题切换(若有入口) | — | `src/views/common/theme.vue` | 工具 | 未改 |

### 6.5 进度汇总

| 状态 | 数量 |
|------|------|
| 已改 | 0 |
| 进行中 | 2（Token 脚手架文件） |
| 未改 | 49+ |
| **合计** | 51 路由 + 基础设施 |

---

## 7. 管理端 UI 铁律（实施时逐条对照）

1. **功能零回归**：接口、路由、权限、表格列、表单字段、校验、跳转参数一律不动
2. **禁止替换/删除 Logo**：`main-navbar.vue` 中 `avatar.png` / `entryName` 展示链保留
3. **侧栏唯一选中态**：Brand 字 + BrandLite 底 + 左 3px 条；禁止整栏铺 Brand
4. **列表唯一骨架**：hero → 筛选白卡 → 表格白卡
5. **按钮**：主操作用实体 `el-button`；内页 primary 透明底 + Brand 字；登录提交实心 Brand
6. **禁止** `.site-wrapper .el-button--primary { background: Brand }` 一刀切实底
7. **图标**：仅用现有 `icon-svg` / `el-icon-*`；collapse 后图标仍可见
8. **顶栏用户区**：`el-dropdown` → user-pill，`display:flex; align-items:center; line-height:1`
9. **表格**：浅灰表头；手机号/邀请码等禁止整格 Brand 背景
10. **SFC 可编译**：不引入缺失字体；不升级依赖版本

---

## 8. 风险与假设

| 风险 | 影响 | 缓解 |
|------|------|------|
| 实际为 Vue 2 + Element UI，与任务描述 Vue 3 + Element Plus 不符 | 计划写法需适配 Options API | 本计划已按实际栈编写；禁止框架迁移 |
| Brand `#d1fff7` 极浅，白底对比度不足 | 按钮/文字可读性 | 交互态用 BrandDeep；文字用 `#1A2433` |
| Element UI 无 `#d1fff7` 预制主题 | primary 色不准 | gulp 生成或 CSS 变量覆盖 |
| 列表页 40+，工作量大 | 周期 / 遗漏 | Phase 5 先立 3 个模板页再批量 |
| `_base.scss` 与 scaffold CSS 双轨 | 样式冲突 | Phase 1 合并为单一 Token 源 |
| `main-content.vue` 外包 `el-card` | 与 nf-table-card 双边框 | Phase 2 评估去 card 或改 body-style |
| 深色侧栏为 store 默认 | 新用户仍见旧 UI | Phase 1 改 `sidebarLayoutSkin` 默认浅色 |
| node_modules 缺失 | 无法 build | Phase 0 先 install |

**假设**：

- 无设计图，严格按 `yanglao-admin-v1` 配方执行
- 后端 API 与字段保持不变
- 登录页采用「左品牌 + 右表单」或「浅底高级单卡」之一（实施时二选一，写入 PR 说明）

---

## 9. 依赖与版本

- **禁止**升级 `vue` / `element-ui` / `webpack` / Node 大版本
- **禁止**新增 UI 框架（Ant Design Vue 等）
- 若需 gulp 生成 Element 主题，使用项目现有 `gulpfile.js` 流程，不新增 `@latest` 依赖

---

## 10. 确认

- [ ] 产品 / 负责人已确认本计划
- [ ] 基线 `npm run build` 已通过
- [ ] 确认后可按 Phase 0 → 7 顺序入队开发任务

---

## 附录 A · 登录页建议形态（无设计图）

推荐方案 **B1 · 分屏登录**（现代、改动可控）：

```
┌─────────────────────────────────────────────────────┐
│  PageBg #F4F6FA（或极淡 Brand 渐变）                  │
│  ┌──────────────────┬─────────────────────────────┐ │
│  │ Brand 品牌区      │  白卡表单                    │ │
│  │ logo + entryName │  账号 / 密码 / 验证码         │ │
│  │ 一句产品说明      │  [ 登录 ] 实心 Brand         │ │
│  └──────────────────┴─────────────────────────────┘ │
└─────────────────────────────────────────────────────┘
```

备选 **B2 · 居中高级卡片**：全幅浅底 + 阴影卡片 + 顶部小 logo，适合窄屏。

---

## 附录 B · 代表列表页改造示意（userList）

**改前**：tabs + inline 筛选项 + 裸 table  
**改后**：

1. `nf-page-hero`：badge「用户中心」+ 标题「用户列表」+ 说明
2. `nf-filter-card`：原有昵称/手机号/邀请码/渠道筛选项整体迁入
3. tabs（若有）紧贴 `nf-table-card`
4. `nf-table-card`：原有 `el-table` + 分页

**不动**：`select()` / `cleans()` / 列定义 / 接口 URL / 权限指令
