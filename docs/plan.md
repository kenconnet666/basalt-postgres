# basalt-postgres 计划

| 步 | 内容 | 状态 |
|---|---|---|
| 0 | 线协议编解码（`protocol.bsl`：Writer / Reader / frame / error_field）、SCRAM-SHA-256 客户端（`scram.bsl`，RFC 7677 的例子字节对） | ✅（2026-12-20） |
| 1 | 连接、启动、认证（明文、SCRAM）、简单查询（`conn.bsl`；对 WSL 里的 PostgreSQL 19 实测：`select`、NULL、SQLSTATE 42P01）；md5 认证、TLS（`SSLRequest`）、`exec` 还没做 | 🟡 |
| 2 | 查询、按位置解码一行（类型映射的默认规则，design.md 第 2 节） | ⬜ |
| 3 | 参数绑定：扩展查询协议一次流水线（Parse / Bind / Describe / Execute / Sync，参数和结果按文本；`query_params` / `query_args`，对 PG 19 测过含 NULL 和引号）✅；命名的预编译语句和缓存、二进制格式 ⬜ | 🟡 |
| 4 | 事务（`begin` / `commit` / `rollback`，`defer` / `errdefer` 的写法） | ⬜ |
| 5 | 连接池、超时、取消 | ⬜ |
| 6 | 真数据库的测试（CI 的 services），和内存查询的差分测试 | ⬜ |
