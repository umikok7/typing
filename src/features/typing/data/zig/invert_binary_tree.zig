const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn invertTree(root: ?*TreeNode) ?*TreeNode {
        if (root) |n| {
            const t = n.left;
            n.left = n.right;
            n.right = t;
            _ = invertTree(n.left);
            _ = invertTree(n.right);
        }
        return root;
    }
};
