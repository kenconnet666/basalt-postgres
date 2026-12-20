//*
basalt-postgres：纯 basalt 实现线协议 v3，不用 libpq：StartupMessage、认证（明文 / md5 / SCRAM-SHA-256）、`SSLRequest` 后用 `std.tls` 升级；扩展查询协议（`Parse` / `Bind` / `Describe` / `Execute` / `Sync`）；预编译语句名由编译期的 SQL 哈希算好；多条语句流水线；二进制结果；`= ANY($1)` 的数组参数；连接池、`CancelRequest`、`COPY`、`LISTEN / NOTIFY`。

骨架：接口和实现按 docs/plan.md 的顺序做。
*//
