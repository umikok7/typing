const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn isSymmetric(root: ?*TreeNode) bool {
        if (root) |r| return mirror(r.left, r.right);
        return true;
    }
    fn mirror(a: ?*TreeNode, b: ?*TreeNode) bool {
        if (a == null or b == null) return a == null and b == null;
        return a.?.val == b.?.val and mirror(a.?.left, b.?.right) and mirror(a.?.right, b.?.left);
    }
};
