const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn reverseKGroup(head: ?*ListNode, k: usize) ?*ListNode {
        if (k <= 1) return head;
        var dummy = ListNode{ .val = 0, .next = head };
        var before: *ListNode = &dummy;
        while (true) {
            var end: ?*ListNode = before;
            var n: usize = 0;
            while (n < k) : (n += 1) {
                end = if (end) |p| p.next else null;
            }
            if (end == null) break;
            const after = end.?.next;
            var cur = before.next;
            var prev = after;
            while (cur != after) {
                const next = cur.?.next;
                cur.?.next = prev;
                prev = cur;
                cur = next;
            }
            const old = before.next;
            before.next = prev;
            before = old.?;
        }
        return dummy.next;
    }
};
