const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn kthSmallest(root: ?*TreeNode, k: usize) i32 {
        var stack = std.ArrayList(*TreeNode).init(std.heap.page_allocator);
        defer stack.deinit();
        var cur = root;
        var count: usize = 0;
        while (cur != null or stack.items.len > 0) {
            while (cur) |n| {
                stack.append(n) catch unreachable;
                cur = n.left;
            }
            cur = stack.pop();
            count += 1;
            if (count == k) return cur.?.val;
            cur = cur.?.right;
        }
        return -1;
    }
};
