# NOTICE — 衍生作品与署名声明

## 上游来源

- 项目名称：**柠檬跨境ERP（Lemon Ecom ERP）**
- 上游作者 / 组织：**MakeSomeFakeNews**
- 上游仓库：https://github.com/MakeSomeFakeNews/lemon-ecom
- 衍生基准提交：`ee57773e0c50dd68a8155c985dc5ebf1bca10882`（2026-12-25）
- 上游许可：**GNU General Public License v3.0**（完整协议文本见本仓库 `LICENSE`）

本项目 **星航跨境ERP（NovaEcom ERP）** 是上述上游项目的合法衍生版本，通过 GitHub Fork 保留血缘关系，并依据 GPL-3.0 第 4、5 节以相同许可公开发布。上游原作者的版权声明及 `LICENSE` 文件完整保留，未做任何删改。

## 本衍生版本的主要修改

1. **独立品牌与视觉体系**：新名称、新 Logo（北极星与星轨）、favicon、登录页与工作台视觉配色、系统默认名称、AI 助手欢迎语、打印默认公司名、中英文品牌标语。
2. **演示数据与租户品牌化**：内置演示租户改为「星航科技」，初始化脚本与演示公司名同步更新。
3. **国内构建加速**：Gradle Wrapper 与构建依赖优先使用腾讯云 / 阿里云镜像，官方源兜底，缩短首次构建时间。
4. **免装数据库体验修复**：修复 `bootTestRun` 缺少 H2 数据源与内存缓存参数的问题，自动转换 MySQL 初始化脚本为 H2 兼容脚本，并新增 MyBatis `DatabaseIdProvider` 使价格记忆 upsert 按方言选择实现，令上游文档承诺的「免装 MySQL / Redis 体验」及全部演示数据真正可用。
5. **容器与发布链路品牌化**：Docker Compose 项目名、数据库名、镜像名、Release 产物名、CI/Release 工作流文案统一为 NovaEcom ERP。
6. **安全与部署体验**：明确开发环境 JWT 默认密钥仅用于本地体验，生产必须通过环境变量注入；新增一键本地启动脚本 `start-local.bat` / `start-local.sh`。
7. **文档**：新增本 `NOTICE.md`、`CITATION.cff`、`SECURITY.md`、`CHANGELOG.md`，重写 `README.md`，上游完整功能说明归档于 `docs/UPSTREAM_README.md`。

## 许可与再分发

- 本衍生版本整体继续采用 **GPL-3.0-only** 许可；你可以自由使用、修改、分发，包括商业使用，但分发时必须保留本声明、`LICENSE` 与上游版权及源码获取途径。
- 若将本项目的修改版通过网络向用户提供交互，须按 AGPL 之外的 GPL-3.0 规则提供对应源码（详见 `LICENSE`）。
- 上游完整功能文档见 `docs/UPSTREAM_README.md`，上游技术问题可参考原仓库。

感谢 MakeSomeFakeNews 开源柠檬跨境ERP，让本项目得以在其扎实的跨境电商业务底座上继续演进。
