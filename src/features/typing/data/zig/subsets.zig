const std = @import("std");

pub const Solution = struct {
    pub fn subsets(allocator: std.mem.Allocator, nums: []const i32) ![][]i32 {
        var out = std.ArrayList([]i32).init(allocator);
        var path = std.ArrayList(i32).init(allocator);
        try subsetDfs(allocator, nums, 0, &path, &out);
        return out.toOwnedSlice();
    }
    fn subsetDfs(a: std.mem.Allocator, n: []const i32, start: usize, p: *std.ArrayList(i32), o: *std.ArrayList([]i32)) !void {
        try o.append(try a.dupe(i32, p.items));
        for (start..n.len) |i| {
            try p.append(n[i]);
            try subsetDfs(a, n, i + 1, p, o);
            _ = p.pop();
        }
    }
};
