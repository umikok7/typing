const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn addTwoNumbers(allocator: std.mem.Allocator, a: ?*ListNode, b: ?*ListNode) !?*ListNode {
        var dummy = ListNode{ .val = 0 };
        var tail: *ListNode = &dummy;
        var x = a;
        var y = b;
        var carry: i32 = 0;
        while (x != null or y != null or carry != 0) {
            const sum = (if (x) |n| n.val else 0) + (if (y) |n| n.val else 0) + carry;
            carry = @divTrunc(sum, 10);
            const node = try allocator.create(ListNode);
            node.* = .{ .val = @mod(sum, 10) };
            tail.next = node;
            tail = node;
            x = if (x) |n| n.next else null;
            y = if (y) |n| n.next else null;
        }
        return dummy.next;
    }
};
