//*
basalt-postgres：纯 basalt 实现的 PostgreSQL 线协议 v3，不用 libpq。
已做：StartupMessage、认证（明文、SCRAM-SHA-256）、简单查询、扩展查询协议的带参数查询（文本参数）、结果按位置解码成结构体（std.db.decode）。
不做：md5 认证（PostgreSQL 18 起已弃用，std 里也没有 MD5）。
TLS：`Options.tls = .{ .host = …, .roots = … }`（SSLRequest 后用 std.tls 握手；不给 roots 用系统根证书，自签的服务器装进 RootStore 传 roots）。
还没做：预编译语句缓存、二进制结果、数组参数、连接池、CancelRequest、COPY、LISTEN / NOTIFY。

    var conn = try postgres.Conn.connect(a, io.blocking(), io.Address.localhost(5432), .{ .user = "u", .password = "p", .database = "d" });
    var r = try conn.query_args("select name from users where id = $1", .{id});
    const row = try r.decode(Row, 0);
*//

pub import .conn.{Conn, Options, TlsOptions, Result};
