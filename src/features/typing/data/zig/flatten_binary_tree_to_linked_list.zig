const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn flatten(root: ?*TreeNode) void {
        var cur = root;
        while (cur) |n| {
            if (n.left) |left| {
                var tail = left;
                while (tail.right) |r| tail = r;
                tail.right = n.right;
                n.right = left;
                n.left = null;
            }
            cur = n.right;
        }
    }
};
