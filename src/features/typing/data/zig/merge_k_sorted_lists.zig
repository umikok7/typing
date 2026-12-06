const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn mergeKLists(allocator: std.mem.Allocator, lists: []?*ListNode) !?*ListNode {
        var nodes = std.ArrayList(i32).init(allocator);
        for (lists) |head| {
            var p = head;
            while (p) |n| {
                try nodes.append(n.val);
                p = n.next;
            }
        }
        std.mem.sort(i32, nodes.items, {}, lessI32);
        var dummy = ListNode{ .val = 0 };
        var tail: *ListNode = &dummy;
        for (nodes.items) |v| {
            const n = try allocator.create(ListNode);
            n.* = .{ .val = v };
            tail.next = n;
            tail = n;
        }
        return dummy.next;
    }
    fn lessI32(_: void, a: i32, b: i32) bool {
        return a < b;
    }
};
