<div align="center">

# **省钱兄JAVA村里租房三端开源系统（JAVA + Uni-app + Vue2）**

**服务端 · 管理端 · 用户端**

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![JDK](https://img.shields.io/badge/JDK-1.8-orange.svg)](docs/服务端-功能说明.md)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.6.11-6DB33F.svg)](docs/服务端-功能说明.md)
[![Vue](https://img.shields.io/badge/Vue-2.5-42b883.svg)](docs/管理端-功能说明.md)
[![uni-app](https://img.shields.io/badge/uni--app-用户端-2b9939.svg)](user/manifest.json)

八年沉淀，分批次开源由 AI 辅助开发的系统源码。  
开源为生态，服务才是根基。欢迎各位开发者一同交流。

</div>

---
⭐ 如果觉得项目不错，请点击右上角 Star 收藏支持！您的 Star 是我们持续开源迭代的最大动力！

## **1. 项目简介**

**省钱兄JAVA村里租房三端开源系统**是一套房屋出租信息发布与找房业务系统，采用前后端分离架构，服务端、管理端、用户端全套代码开源。用户端应用名是「面芽租房」，管理端窗口标题是「面芽租房系统」。

服务端基于 **Spring Boot 2.6.11**（**Java 8**）构建，工程名 `cunlizufang`，负责接口、数据库，以及支付、短信、文件上传等外部能力。启动类是 `com.sqx.SqxApplication`。控制台出现「启动成功」即表示起来了。
管理端基于 **Vue 2.5** 与 **Element UI** 开发。工作人员在电脑浏览器里审核房源和实名、配置首页轮播与筛选条件、处理订单和提现，并填写微信、支付宝、短信参数。
用户端基于 **uni-app**（Vue 2）开发，覆盖 H5 与微信小程序。底部三个栏目是 **首页**、**发布房源**、**我的**。用户可以按城市找房，用户型、价格、区域和配套筛选，查看房屋详情；房东可以填写资料入驻并发布房源。消息、收藏、浏览记录、客服、邀请和推广在对应页面里。

本仓库为服务端、管理端、用户端全套源码。线上 H5 是 [https://clzf.xianmxkj.com](https://clzf.xianmxkj.com)，页面标题为「面芽租房」。用户端接口写在 [`user/common/config.js`](user/common/config.js)，当前指向 `https://clzf.xianmxkj.com/sqx_fast`。管理端开发代理写在 [`admin/config/index.js`](admin/config/index.js)，当前指向 `https://clzfadmin.xianmxkj.com/sqx_fast/`。

- **官方网站开源计划**：[https://www.xiansqx.com](https://www.xiansqx.com)
- **产品官网**：[https://www.xiansqx.cn](https://www.xiansqx.cn)
- **官方文档**：[功能说明与运行教程](docs/服务端-运行教程.md)
- **Gitee 仓库**：[https://gitee.com/maxiaodong1996/sqx-housetenancy.git](https://gitee.com/maxiaodong1996/sqx-housetenancy.git)
- **GitHub 仓库**：[https://github.com/yuyang7816/sqx-housetenancy.git](https://github.com/yuyang7816/sqx-housetenancy.git)

## **2. 移动端界面预览**

截图来自本项目线上 H5（`https://clzf.xianmxkj.com`），按 390×844 手机视口截取。底部栏目是 **首页**、**发布房源**、**我的**。消息不在底部栏里，从页面进入。截图时房源列表接口没有返回数据，首页是空列表；消息页也没有会话。发布房源、我的、登录是同一站点当时打开的真实页面。

<div align="center">

| 首页 | 发布房源 | 消息 | 我的 | 登录 |
| :---: | :---: | :---: | :---: | :---: |
| <img src="https://zufang.xianmxkj.com/file/uploadPath/2026/11/13/12d7a491b6e543b1c0b04a2bfa041374.png" width="160" alt="首页" /> | <img src="https://zufang.xianmxkj.com/file/uploadPath/2026/11/13/7731f111274643e7892a5b369f00537d.png" width="160" alt="发布房源" /> | <img src="https://zufang.xianmxkj.com/file/uploadPath/2026/11/13/64ef0a1707d3805462a313e2240822f8.png" width="160" alt="消息" /> | <img src="https://zufang.xianmxkj.com/file/uploadPath/2026/11/13/8b8644a4cbe9157510d57982a4b1a147.png" width="160" alt="我的" /> | <img src="https://zufang.xianmxkj.com/file/uploadPath/2026/11/13/2a38424c4df9b0cdf17bf5c8f0be543a.png" width="160" alt="登录" /> |

</div>

## **3. 开源说明**

> **【省钱兄科技｜开源计划启动】**
>
> 八年沉淀，我们将分批次开源全套由 AI 辅助开发的系统源码。  
> 本项目采用 **Apache 2.0** 许可协议，源码供学习、技术研究、商业使用、二次开发与参考使用。  
> **开源为生态，服务才是根基；** 欢迎各位开发者一同交流。

## **4. 快速开始**

建议顺序：**先服务端，再管理端，最后用户端。** 要登录本机数据、审核房源，需要服务端已经启动。只想先看用户端界面时，线上 H5 [https://clzf.xianmxkj.com](https://clzf.xianmxkj.com) 已经可以直接打开。

**说明：** 仓库里的管理端**不包含**可直接运行的 `node_modules`。克隆或下载后，在 **`admin`** 目录下**必须先执行一次** `npm install`，再启动开发命令。用户端用 HBuilderX 打开 `user` 目录运行，这个目录没有 `package.json`，不要在这里执行 `npm run dev`。更细的点击步骤见 [docs](docs/服务端-运行教程.md)。

### **4.1 服务端**

安装 **JDK 8**、**Maven**、**MySQL**（5.7 或 8.0，字符集 `utf8mb4`）。新建数据库 `cunlizufang`，导入 [`server/db/zufang.sql`](server/db/zufang.sql)。这一份脚本里已经包含房源、用户、订单、菜单等表和初始数据，但不会自动建库。

[`server/src/main/resources/application.yml`](server/src/main/resources/application.yml) 里 `spring.profiles.active` 当前是 **`prod`**，实际连库读的是 [`application-prod.yml`](server/src/main/resources/application-prod.yml)。把其中的地址、`username`、`password` 改成你自己的 MySQL。库名如果不用 `cunlizufang`，这里的库名要一起改。仓库里的这份配置指向的是远程库，启动前请改成你自己的库，不要沿用文件里的账号。

Redis **默认关闭**。`application.yml` 里 `spring.redis.open` 和 `sqx.redis.open` 都是 `false`，不启 Redis 也能启动。只有你把这两处改成 `true`，才需要本机 Redis。

在 `server` 目录用 Maven 启动，或用 IDEA 运行启动类 `com.sqx.SqxApplication`。默认 **端口 8081**，上下文路径 **`/sqx_fast`**。控制台出现「启动成功」即表示起来了。接口文档为 `http://127.0.0.1:8081/sqx_fast/swagger-ui.html`。

导入脚本后的管理端账号是 `admin`，密码是 `123456`。这是后台登录账号，不是 MySQL 的 root 密码。

更完整的模块说明见 [服务端功能说明](docs/服务端-功能说明.md)。

### **4.2 管理端**

安装 **Node.js 18.13** 或更高版本。进入 `admin` 目录，**首次运行前**安装依赖并启动：

```bash
cd admin
npm install
npm run dev
```

开发服务端口是 **8001**。浏览器打开 `http://127.0.0.1:8001`，窗口标题为「面芽租房系统」。

本机联调时，把 [`admin/config/index.js`](admin/config/index.js) 里 `proxyTable` 的 `target` 改成 `http://127.0.0.1:8081/sqx_fast/`。仓库里现在写的是线上地址 `https://clzfadmin.xianmxkj.com/sqx_fast/`，不改的话，本地页面连的仍是线上接口。`pathRewrite` 会去掉路径里的 `/sqx_fast`，`target` 末尾要保留 `/sqx_fast/`。只有你把服务端端口改掉，才需要改这个地址。页面技术是 **Vue 2.5.16**、**Element UI 2.8.2**、**Webpack 4**。

菜单和按钮说明见 [管理端功能说明](docs/管理端-功能说明.md)，安装与登录排查见 [管理端运行教程](docs/管理端-运行教程.md)。

### **4.3 用户端**

安装 **HBuilderX**。用「文件 → 打开目录」选中 **`user`** 这一层（里面能看到 `pages.json`、`manifest.json`），不要选整个三端根目录。然后「运行 → 运行到浏览器」。

`user` 目录没有 `package.json`，不能用 `npm run dev:h5` 启动。

浏览器打开后，顶部标题是「面芽租房」，底部应能看到 **首页、发布房源、我的**。

接口地址在 [`user/common/config.js`](user/common/config.js)，[`user/config.js`](user/config.js) 里也有一份基地址。两处当前都指向线上：

- 接口：`https://clzf.xianmxkj.com/sqx_fast`
- 客服与聊天：`wss://clzf.xianmxkj.com/wss/`

要连本机服务端时，把这两处改成 `http://127.0.0.1:8081/sqx_fast`，WebSocket 改成 `ws://127.0.0.1:8081/sqx_fast/`。文件里留有注释掉的本机地址，改的时候两处一起改，避免一个走线上、一个走本机。

界面组件是 **uView UI 1.8.4**。三个底部栏目的用法见 [用户端功能说明](docs/用户端-功能说明.md)，运行步骤见 [用户端运行教程](docs/用户端-运行教程.md)。

微信小程序需安装微信开发者工具，并在 `manifest.json` 里换成你自己的小程序 AppId。

## **5. 文档**

| 文档 | 内容 |
|---|---|
| [服务端运行教程](docs/服务端-运行教程.md) | 安装 JDK、建库、导入脚本、改配置、怎样算启动成功 |
| [管理端运行教程](docs/管理端-运行教程.md) | 安装 Node、把代理改到本机、`npm run dev`、登录后台 |
| [用户端运行教程](docs/用户端-运行教程.md) | 用 HBuilderX 打开 `user`，切换线上或本机接口 |
| [服务端功能说明](docs/服务端-功能说明.md) | 端口、登录方式、房源、订单、消息、支付各自做什么 |
| [管理端功能说明](docs/管理端-功能说明.md) | 左侧菜单、房源审核、用户、订单、装修每个页面能做什么 |
| [用户端功能说明](docs/用户端-功能说明.md) | 三个底部栏目、找房筛选、发布房源、消息和我的 |

## **6. 目录结构**

```text
.
├── server/                  服务端。Spring Boot，启动类 com.sqx.SqxApplication
│   ├── db/
│   │   └── zufang.sql
│   └── src/main/
│       ├── java/com/sqx/   启动类与业务模块（房源、用户、订单、支付、消息等）
│       └── resources/      application.yml、application-prod.yml
├── admin/                   管理端。Vue 2 + Element UI + Webpack，开发端口 8001
├── user/                    用户端。uni-app，应用名「面芽租房」
├── docs/                    三端运行教程和功能说明，移动端预览图在 docs/images
├── LICENSE
└── README.md
```

## **7. 核心特性与技术栈**

### **7.1 产品能力**

**用户端**

- **首页**：选城市、搜索「你想住在哪里呢？」、轮播、按户型、价格、区域筛选，更多里可以按配套、楼层、押金、亮点筛选，并看推荐房源。
- **房源**：整租、合租、长租、短租、公寓等分类，房屋详情看图片、租金、户型、面积、楼层、朝向和地址。
- **发布房源**：底部「发布房源」进入发布租房页，展示房东评价和常见问题。开关打开时可以填写房东资料并支付入驻，再发布房源、管理房屋。
- **消息**：搜索联系人、系统消息、在线客服和聊天记录。这一页不在底部三个栏目里。
- **我的**：登录、我的收藏、浏览记录、客服中心、邀请好友、举报中心、推广中心、帮助中心、意见反馈。登录后还有设置。钱包、订单、实名、我的发布等页面在分包里。

**管理端**

- **房源与审核**：房源管理（通过、拒绝、封禁）、认证审核、筛选配置、区域管理、首页装修。
- **用户与交易**：用户中心、订单中心、财务中心（转账、退款）、会员配置、注销信息。
- **消息与内容**：消息中心、聊天记录、帮助中心。微信、支付宝、短信参数在系统配置里填写。
- **系统**：数据中心、管理员、角色、菜单。数字来自自己的数据库。

### **7.2 服务端**

| 类别 | 技术 | 版本 | 用来做什么 |
|---|---|---|---|
| 语言 | **Java** | **1.8** | 整个服务端。按 `pom.xml` 使用 JDK 8 |
| 框架 | **Spring Boot** | **2.6.11** | 提供接口，端口 `8081`，路径 `/sqx_fast` |
| 构建 | **Maven** | 3.6 及以上 | 下载依赖、编译、启动 |
| 数据库 | **MySQL** | 5.7 或 8.0 | 业务数据。库名 `cunlizufang`，脚本是 `db/zufang.sql` |
| 数据库访问 | **MyBatis-Plus** | 3.2.0 | 读写表 |
| 连接池 | **Druid** | 1.1.10 | 管理数据库连接 |
| 缓存 | **Redis** | 可选 | 配置里默认关闭。改成开启后才连接本机 Redis |
| 管理端登录 | **Apache Shiro** | 1.4.0 | 后台账号、角色、菜单权限，登录页带图片验证码 |
| 用户端登录 | **JWT** | 请求头 `token` | 用户登录后的凭证，配置在 `application.yml` |
| 接口文档 | **Swagger** | 2.7.0 | 浏览器打开 `swagger-ui.html` 查看接口 |
| 对象存储 | **阿里云 OSS**、**七牛** | OSS SDK 3.4.0 | 可选。密钥在系统配置或云存储配置里填写 |

### **7.3 管理端**

| 类别 | 技术 | 版本 | 用来做什么 |
|---|---|---|---|
| 运行环境 | **Node.js** | 18.13 及以上 | 安装依赖、启动开发网站 |
| 页面框架 | **Vue** | 2.5.16 | 后台每一个页面 |
| 构建 | **Webpack** | 4.47 | 开发时热更新，默认端口 `8001` |
| 界面组件 | **Element UI** | 2.8.2 | 表格、表单、弹窗、菜单 |
| 页面跳转 | **Vue Router** | 3.0.1 | 登录页和各业务页的地址 |
| 状态 | **Vuex** | 3.0.1 | 记住登录状态 |
| 请求 | **Axios** | 0.17.1 | 把操作发给服务端 |

### **7.4 用户端**

| 类别 | 技术 | 版本 | 用来做什么 |
|---|---|---|---|
| 框架 | **uni-app**（Vue 2） | Vue 2 | 同一套页面可运行到浏览器、微信小程序 |
| 开发工具 | **HBuilderX** | 正式版 | 打开 `user` 目录，运行到 Chrome 或微信开发者工具 |
| 界面组件 | **uView UI** | 1.8.4 | 按钮、输入框、轮播、弹窗。不负责付款 |
| 应用名 | 面芽租房 | 见 `manifest.json` | 底部栏目：首页、发布房源、我的 |
| 微信小程序 | 微信开发者工具 | 可选 | 要自己的小程序 AppId 才能真机预览 |

## **8. 开源协议**

<div align="center">

本仓库使用 **Apache License 2.0**

全文见 [LICENSE](LICENSE)

</div>

## **9. 社区与支持**

运行、二次开发或商务合作，可以联系 **省钱兄科技**。

使用过程中如果接口起不来、页面打不开，先按本文 **4. 快速开始** 和 `docs` 里的运行教程排查。短信、微信、支付宝等密钥需要自行申请，并在管理端系统配置中填写。仍解决不了时，可通过官方渠道说明你的环境和报错。

当前项目正在测试中，如遇到 BUG，可自行修复或者留言反馈，我们将第一时间进行版本迭代。  
欢迎一起交流学习。开源是把源码开放出来，具体落地、定制和长期维护仍由服务来承接。

<div align="center">

<img src="docs/images/community-qr.jpg" alt="省钱兄科技二维码" width="220" />

**省钱兄科技**

</div>
