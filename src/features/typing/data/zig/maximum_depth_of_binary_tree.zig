const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn maxDepth(root: ?*TreeNode) i32 {
        if (root) |n| return 1 + @max(maxDepth(n.left), maxDepth(n.right));
        return 0;
    }
};
