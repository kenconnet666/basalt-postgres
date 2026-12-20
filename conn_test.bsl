// 连真的 PostgreSQL（WSL 里的容器：127.0.0.1:55432，用户 / 密码 / 库都是 basalt；没有就跳过）。
import std.core.testing;
import std.io;

fn open() ?Conn {
    return Conn.connect(testing.allocator(), io.blocking(), io.Address.localhost(55432), .{ .user = "basalt", .password = "basalt", .database = "basalt" }) catch null;
}

test "简单查询" {
    var c = open() ?? return;
    defer c.close();
    var r = try c.query("select 1 as one, 'x' as s, null as n");
    defer r.deinit();
    try #expect(r.ncols == 3 and r.rows() == 1);
    try #expect(r.get(0, 0).! == "1");
    try #expect(r.get(0, 1).! == "x");
    try #expect(r.get(0, 2) == null);
    try #expect(r.names.items[1] == "s");
}

test "服务器的错误" {
    var c = open() ?? return;
    defer c.close();
    var bad = c.query("select * from no_such_table") catch |e| {
        try #expect(e == error.server_error);
        try #expect(c.last_code[0..] == "42P01");
        return;
    };
    bad.deinit();
    try #expect(false);
}

test "连得上（本机有容器时）" {
    var c = open() ?? {
        io.println("skip: no PostgreSQL on 127.0.0.1:55432");
        return;
    };
    defer c.close();
    try #expect(c.pid != 0);
    io.println($"connected, backend pid {c.pid}");
}

test "解码成结构体" {
    var c = open() ?? return;
    defer c.close();
    var r = try c.query("select 'ada' as name, 36 as age, null as score, true as ok");
    defer r.deinit();
    const Row = struct { name: []const u8, age: i64, score: ?f64, ok: bool };
    const row = try r.decode(Row, 0);
    try #expect(row.name == "ada" and row.age == 36 and row.score == null and row.ok);
}
