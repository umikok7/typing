const std = @import("std");

pub const Solution = struct {
    pub const Node = struct { val: i32, next: ?*Node = null, random: ?*Node = null };
    pub fn copyRandomList(a: std.mem.Allocator, head: ?*Node) !?*Node {
        var map = std.AutoHashMap(*Node, *Node).init(a);
        defer map.deinit();
        var p = head;
        while (p) |n| {
            const c = try a.create(Node);
            c.* = .{ .val = n.val };
            try map.put(n, c);
            p = n.next;
        }
        p = head;
        while (p) |n| {
            const c = map.get(n).?;
            c.next = if (n.next) |v| map.get(v) else null;
            c.random = if (n.random) |v| map.get(v) else null;
            p = n.next;
        }
        return if (head) |n| map.get(n) else null;
    }
};
