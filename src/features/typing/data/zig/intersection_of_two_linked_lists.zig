const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn getIntersectionNode(a: ?*ListNode, b: ?*ListNode) ?*ListNode {
        var x = a;
        var y = b;
        while (x != y) {
            x = if (x) |n| n.next else b;
            y = if (y) |n| n.next else a;
        }
        return x;
    }
};
