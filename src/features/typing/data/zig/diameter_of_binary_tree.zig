const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn diameterOfBinaryTree(root: ?*TreeNode) i32 {
        var d: i32 = 0;
        _ = depth(root, &d);
        return d;
    }
    fn depth(n: ?*TreeNode, d: *i32) i32 {
        if (n) |p| {
            const l = depth(p.left, d);
            const r = depth(p.right, d);
            d.* = @max(d.*, l + r);
            return 1 + @max(l, r);
        }
        return 0;
    }
};
