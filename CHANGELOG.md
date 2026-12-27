# 更新日志

## v1.0.0-nova（2026-12-27）

基于 `MakeSomeFakeNews/lemon-ecom` @ `ee57773e` 的合法 GPL-3.0 衍生优化版。

### 品牌与体验
- 全新品牌「星航跨境ERP · NovaEcom ERP」，北极星 + 星轨 Logo 与 favicon
- 登录页、工作台欢迎条视觉从柠檬黄切换为星航蓝渐变；新增中英文品牌标语
- 系统默认名称、AI 助手欢迎语、打印默认公司名、登录演示租户统一为「星航科技」
- 初始化脚本注释、演示公司名同步品牌化

### 工程优化
- Gradle Wrapper 与插件/依赖仓库优先使用腾讯云、阿里云镜像，官方源兜底，国内首次构建从超时改为分钟级可用
- 可执行 jar 与 Docker 镜像、Compose 项目、数据库名、Release 打包产物统一为 `novaecom-erp`
- 修复上游「免装数据库体验」启动配置缺口：`bootTestRun` 自动将 MySQL 初始化脚本转换为 H2 LEGACY 兼容脚本并注入内存缓存，使文档承诺的免装 MySQL / Redis 体验真正开箱可用
- 新增 MyBatis `DatabaseIdProvider` 方言适配：价格记忆 upsert 在 MySQL 保留 `ON DUPLICATE KEY UPDATE`，在 H2 演示库改用 `MERGE USING`，消除演示数据中的 3 处兼容性失败（采购、入库、订单）
- 新增 Windows / macOS / Linux 一键本地体验脚本 `start-local.bat`、`start-local.sh`，自动探测便携 JDK 并启动前后端

### 安全与合规
- 明确 `application-dev.yml` 的内置 JWT 密钥仅供本地体验，生产必须设置 `JWT_SECRET`
- 新增 `NOTICE.md`、`CITATION.cff`，保留上游 `LICENSE` 与 GitHub Fork 血缘
- 上游完整功能说明归档至 `docs/UPSTREAM_README.md`

### 默认体验账号
- `admin` / `admin123`（超级管理员）、`test` / `admin123`（只读）
- SaaS 多租户开启时租户名填「星航科技」
