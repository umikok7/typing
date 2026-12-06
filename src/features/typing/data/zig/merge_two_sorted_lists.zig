const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn mergeTwoLists(allocator: std.mem.Allocator, a: ?*ListNode, b: ?*ListNode) !?*ListNode {
        var dummy = ListNode{ .val = 0 };
        var tail: *ListNode = &dummy;
        var x = a;
        var y = b;
        while (x != null and y != null) {
            const src = if (x.?.val <= y.?.val) blk: {
                const n = x.?;
                x = n.next;
                break :blk n;
            } else blk: {
                const n = y.?;
                y = n.next;
                break :blk n;
            };
            tail.next = src;
            tail = src;
        }
        tail.next = if (x) |n| n else y;
        _ = allocator;
        return dummy.next;
    }
};
