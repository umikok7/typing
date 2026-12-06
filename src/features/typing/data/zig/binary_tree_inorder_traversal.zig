const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn inorderTraversal(a: std.mem.Allocator, root: ?*TreeNode) ![]i32 {
        var out = std.ArrayList(i32).init(a);
        try inorder(root, &out);
        return out.toOwnedSlice();
    }
    fn inorder(n: ?*TreeNode, o: *std.ArrayList(i32)) !void {
        if (n) |p| {
            try inorder(p.left, o);
            try o.append(p.val);
            try inorder(p.right, o);
        }
    }
};
