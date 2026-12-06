const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn pathSum(a: std.mem.Allocator, root: ?*TreeNode, target: i64) !i32 {
        var counts = std.AutoHashMap(i64, i32).init(a);
        defer counts.deinit();
        try counts.put(0, 1);
        return pathDfs(root, 0, target, &counts);
    }
    fn pathDfs(n: ?*TreeNode, sum: i64, target: i64, m: *std.AutoHashMap(i64, i32)) !i32 {
        if (n) |p| {
            const cur = sum + p.val;
            var total = m.get(cur - target) orelse 0;
            try m.put(cur, (m.get(cur) orelse 0) + 1);
            total += try pathDfs(p.left, cur, target, m);
            total += try pathDfs(p.right, cur, target, m);
            try m.put(cur, m.get(cur).? - 1);
            return total;
        }
        return 0;
    }
};
