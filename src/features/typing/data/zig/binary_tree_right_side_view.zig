const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn rightSideView(a: std.mem.Allocator, root: ?*TreeNode) ![]i32 {
        var out = std.ArrayList(i32).init(a);
        if (root == null) return out.toOwnedSlice();
        var q = std.ArrayList(*TreeNode).init(a);
        try q.append(root.?);
        var start: usize = 0;
        while (start < q.items.len) {
            const end = q.items.len;
            for (start..end) |i| {
                const n = q.items[i];
                if (i == end - 1) try out.append(n.val);
                if (n.left) |l| try q.append(l);
                if (n.right) |r| try q.append(r);
            }
            start = end;
        }
        return out.toOwnedSlice();
    }
};
