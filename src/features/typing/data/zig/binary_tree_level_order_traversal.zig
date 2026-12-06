const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn levelOrder(a: std.mem.Allocator, root: ?*TreeNode) ![][]i32 {
        var rows = std.ArrayList([]i32).init(a);
        if (root == null) return rows.toOwnedSlice();
        var q = std.ArrayList(*TreeNode).init(a);
        try q.append(root.?);
        var start: usize = 0;
        while (start < q.items.len) {
            const end = q.items.len;
            const row = try a.alloc(i32, end - start);
            for (start..end) |i| {
                const n = q.items[i];
                row[i - start] = n.val;
                if (n.left) |l| try q.append(l);
                if (n.right) |r| try q.append(r);
            }
            try rows.append(row);
            start = end;
        }
        return rows.toOwnedSlice();
    }
};
