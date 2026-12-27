<p align="center">
  <img src="lemon-web/public/favicon.svg" width="96" alt="星航跨境ERP" />
</p>

<h1 align="center">星航跨境ERP · NovaEcom ERP</h1>

<p align="center">
  <b>一套系统，管好全球店铺 —— 开源、免费、可私有化部署的跨境电商 ERP 优化版</b><br />
  12 个电商平台 · 刊登定价 · 订单发货 · FBA 与海外仓 · 广告 · 结算利润 · 采购仓库财务一体
</p>

<p align="center">
  <img src="https://img.shields.io/badge/license-GPL--3.0-blue.svg" alt="license" />
  <img src="https://img.shields.io/badge/Java-17-orange.svg" alt="java" />
  <img src="https://img.shields.io/badge/Spring%20Boot-4.1-brightgreen.svg" alt="spring boot" />
  <img src="https://img.shields.io/badge/Vue-3.5-42b883.svg" alt="vue" />
  <img src="https://img.shields.io/badge/derivative-of-lemon--ecom-2563eb.svg" alt="derivative" />
</p>

> **衍生声明**：本项目基于 [@MakeSomeFakeNews](https://github.com/MakeSomeFakeNews) 的 [柠檬跨境ERP（lemon-ecom）](https://github.com/MakeSomeFakeNews/lemon-ecom)（GPL-3.0，基准提交 `ee57773e`）合法衍生，保留 GitHub Fork 血缘、原 `LICENSE` 与版权声明。完整署名与修改清单见 [NOTICE.md](NOTICE.md)，引用信息见 [CITATION.cff](CITATION.cff)。感谢原作者开源这套扎实的跨境电商业务底座。

---

## 相对上游优化了什么

| 方向 | 优化内容 |
| --- | --- |
| **独立品牌视觉** | 全新北极星 + 星轨 Logo / favicon；登录页与工作台从柠檬黄改为星航蓝渐变；中英文标语、系统名称、AI 助手欢迎语、打印公司名、演示租户（「星航科技」）全面统一 |
| **国内构建加速** | Gradle Wrapper 改用腾讯云镜像，插件与依赖优先阿里云镜像、官方源兜底；国内首次构建不再因 `services.gradle.org` 超时失败 |
| **一键本地体验** | 新增 `start-local.bat` / `start-local.sh`：自动探测便携 JDK、启动 H2 内存库演示后端与 Vite 前端并打开浏览器，免装 MySQL / Redis |
| **容器与发布** | Docker Compose 项目/数据库/镜像名、Release 产物名、CI 工作流统一为 `novaecom-erp`；生产 JWT 密钥要求明确标注 |
| **文档与合规** | `README`、`NOTICE.md`、`CITATION.cff`、`CHANGELOG.md` 齐全；上游完整功能文档归档在 [docs/UPSTREAM_README.md](docs/UPSTREAM_README.md) |

业务功能完整继承上游：12 个平台连接器、业财一体、19×12 自动化规则、AI 问数与日报、FBA / 海外仓 / 头程、Flowable 审批流、SaaS 多租户、中英文界面、微信小程序。详见 [上游功能总览](docs/UPSTREAM_README.md#功能总览)。

---

## 快速开始（免装数据库）

**环境要求**：JDK 17+、Node 20+（无需 MySQL、Redis、Docker）。

### 方式一：一键脚本（推荐）

Windows 双击 `start-local.bat`，或在终端执行：

```bash
start-local.bat
```

macOS / Linux：

```bash
chmod +x start-local.sh && ./start-local.sh
```

脚本会自动探测 `.tools/jdk-*` 下的便携 JDK（也可手动设置 `JAVA_HOME`），启动后端与前端并打开 <http://localhost:5173>。首次启动自动生成约 1–2 分钟的演示数据。

### 方式二：手动启动

```bash
# 后端：H2 内存库 + 内存缓存 + 自动演示数据
./gradlew bootTestRun

# 另开终端：前端
cd lemon-web && npm install && npm run dev
```

访问 <http://localhost:5173>。

### 方式三：Docker 生产部署

```bash
cd docker
cp .env.example .env      # 修改密码与 JWT_SECRET（至少 32 字节）
docker compose up -d --build
```

访问 `http://服务器IP:${WEB_PORT:-80}`。

### 默认体验账号

| 账号 | 密码 | 角色 |
| --- | --- | --- |
| `admin` | `admin123` | 超级管理员 |
| `test` | `admin123` | 只读用户 |

开启 SaaS 多租户（`LEMON_TENANT_ENABLED=true`）时，租户名填 **星航科技**。

> 生产环境务必设置 `JWT_SECRET`、`DB_PASSWORD`、`REDIS_PASSWORD` 等环境变量；`application-dev.yml` 中的内置 JWT 密钥仅供本地体验。

---

## 技术栈与结构

- **后端**：Java 17、Spring Boot 4.1、Spring Security + JWT、MyBatis-Plus、Flowable 8、JasperReports 7
- **前端**：Vue 3.5、Vite 7、Ant Design Vue 4.2、Pinia、ECharts 5、vue-i18n
- **数据**：MySQL 8 + Redis（本地体验可切换 H2 + 内存缓存）
- **模块**：`lemon-common` / `lemon-framework` / `lemon-admin` / `lemon-web` / `lemon-mp` / `lemon-modules/*`

模块依赖保持上游单向约束不变，因此可持续合并上游改进：

```bash
git remote add upstream https://github.com/MakeSomeFakeNews/lemon-ecom.git
git fetch upstream && git merge upstream/main
```

---

## 许可与致谢

- 本仓库采用 **GPL-3.0-only**，完整协议见 [LICENSE](LICENSE)。
- 衍生自 [MakeSomeFakeNews/lemon-ecom](https://github.com/MakeSomeFakeNews/lemon-ecom)，保留原作者版权与 Fork 血缘，详见 [NOTICE.md](NOTICE.md)。
- 变更记录见 [CHANGELOG.md](CHANGELOG.md)，安全注意事项见 [SECURITY.md](SECURITY.md)。
