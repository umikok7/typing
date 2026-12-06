const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn removeNthFromEnd(allocator: std.mem.Allocator, head: ?*ListNode, n: usize) !?*ListNode {
        var dummy = ListNode{ .val = 0, .next = head };
        var fast: ?*ListNode = &dummy;
        var i: usize = 0;
        while (i < n) : (i += 1) fast = fast.?.next;
        var slow: *ListNode = &dummy;
        while (fast.?.next) |next| {
            fast = next;
            slow = slow.next.?;
        }
        const removed = slow.next.?;
        slow.next = removed.next;
        _ = allocator;
        return dummy.next;
    }
};
