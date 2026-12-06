const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn maxPathSum(root: ?*TreeNode) i32 {
        var best = std.math.minInt(i32);
        _ = gain(root, &best);
        return best;
    }
    fn gain(n: ?*TreeNode, b: *i32) i32 {
        if (n) |p| {
            const l = @max(0, gain(p.left, b));
            const r = @max(0, gain(p.right, b));
            b.* = @max(b.*, p.val + l + r);
            return p.val + @max(l, r);
        }
        return 0;
    }
};
