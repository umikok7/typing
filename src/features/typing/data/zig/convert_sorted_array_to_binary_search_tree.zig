const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn sortedArrayToBST(a: std.mem.Allocator, nums: []const i32) !?*TreeNode {
        return makeBst(a, nums);
    }
    fn makeBst(a: std.mem.Allocator, n: []const i32) !?*TreeNode {
        if (n.len == 0) return null;
        const m = n.len / 2;
        const root = try a.create(TreeNode);
        root.* = .{ .val = n[m], .left = try makeBst(a, n[0..m]), .right = try makeBst(a, n[m + 1 ..]) };
        return root;
    }
};
