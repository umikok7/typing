const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn lowestCommonAncestor(root: ?*TreeNode, p: ?*TreeNode, q: ?*TreeNode) ?*TreeNode {
        if (root == null or root == p or root == q) return root;
        const l = lowestCommonAncestor(root.?.left, p, q);
        const r = lowestCommonAncestor(root.?.right, p, q);
        if (l != null and r != null) return root;
        return if (l != null) l else r;
    }
};
