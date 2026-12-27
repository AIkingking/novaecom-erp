# 安全说明

## 本地体验与生产部署的区别

- `./gradlew bootTestRun` 使用 H2 内存库、内存缓存与内置演示 JWT 密钥，**仅供本机体验**，请勿直接暴露到公网。
- 生产环境请使用 `application-prod.yml`（`SPRING_PROFILES_ACTIVE=prod`），所有敏感配置必须由环境变量提供，缺失时启动失败：
  - `JWT_SECRET`：至少 32 字节随机值，可用 `openssl rand -base64 48` 生成
  - `DB_PASSWORD`、`REDIS_PASSWORD`、`MYSQL_ROOT_PASSWORD`
  - 可选 `LEMON_CREDENTIAL_KEY`：加密保存平台店铺授权，建议与 `JWT_SECRET` 分开设置
- 默认账号 `admin / admin123` 仅用于演示数据，正式部署后请立即修改密码或在「系统管理 - 参数设置」中开启登录失败锁定、验证码策略。

## 报告安全问题

请通过 GitHub Private Vulnerability Reporting 私下反馈，不要在公开 Issue 中披露漏洞细节。
