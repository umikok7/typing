const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn buildTree(a: std.mem.Allocator, pre: []const i32, inorder: []const i32) !?*TreeNode {
        return build(a, pre, inorder);
    }
    fn build(a: std.mem.Allocator, pre: []const i32, inorder: []const i32) !?*TreeNode {
        if (pre.len == 0) return null;
        const n = try a.create(TreeNode);
        n.* = .{ .val = pre[0] };
        var mid: usize = 0;
        while (mid < inorder.len and inorder[mid] != pre[0]) : (mid += 1) {}
        n.left = try build(a, pre[1 .. mid + 1], inorder[0..mid]);
        n.right = try build(a, pre[mid + 1 ..], inorder[mid + 1 ..]);
        return n;
    }
};
