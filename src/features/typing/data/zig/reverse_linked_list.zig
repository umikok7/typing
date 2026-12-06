const std = @import("std");

pub const Solution = struct {
    pub const ListNode = struct { val: i32, next: ?*ListNode = null };
    pub fn reverseList(head: ?*ListNode) ?*ListNode {
        var cur = head;
        var prev: ?*ListNode = null;
        while (cur) |node| {
            const next = node.next;
            node.next = prev;
            prev = node;
            cur = next;
        }
        return prev;
    }
};
