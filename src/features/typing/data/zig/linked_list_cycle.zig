const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn hasCycle(head: ?*ListNode) bool {
        var slow = head;
        var fast = head;
        while (fast) |f| {
            if (f.next == null) return false;
            slow = slow.?.next;
            fast = f.next.?.next;
            if (slow == fast) return true;
        }
        return false;
    }
};
