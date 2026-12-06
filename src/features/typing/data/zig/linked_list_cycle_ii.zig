const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn detectCycle(head: ?*ListNode) ?*ListNode {
        var slow = head;
        var fast = head;
        while (fast) |f| {
            if (f.next == null) return null;
            slow = slow.?.next;
            fast = f.next.?.next;
            if (slow == fast) {
                var a = head;
                var b = slow;
                while (a != b) {
                    a = a.?.next;
                    b = b.?.next;
                }
                return a;
            }
        }
        return null;
    }
};
