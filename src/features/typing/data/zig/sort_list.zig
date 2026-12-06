const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn sortList(a: std.mem.Allocator, head: ?*ListNode) !?*ListNode {
        var vals = std.ArrayList(i32).init(a);
        var p = head;
        while (p) |n| {
            try vals.append(n.val);
            p = n.next;
        }
        std.mem.sort(i32, vals.items, {}, lessThanI32);
        var dummy = ListNode{ .val = 0 };
        var tail: *ListNode = &dummy;
        for (vals.items) |v| {
            const n = try a.create(ListNode);
            n.* = .{ .val = v };
            tail.next = n;
            tail = n;
        }
        return dummy.next;
    }
    fn lessThanI32(_: void, x: i32, y: i32) bool {
        return x < y;
    }
};
