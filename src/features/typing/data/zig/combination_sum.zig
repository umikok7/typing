const std = @import("std");

pub const Solution = struct {
    pub fn combinationSum(allocator: std.mem.Allocator, candidates: []const i32, target: i32) ![][]i32 {
        var out = std.ArrayList([]i32).init(allocator);
        var path = std.ArrayList(i32).init(allocator);
        try comb(allocator, candidates, target, 0, &path, &out);
        return out.toOwnedSlice();
    }
    fn comb(a: std.mem.Allocator, c: []const i32, left: i32, start: usize, path: *std.ArrayList(i32), out: *std.ArrayList([]i32)) !void {
        if (left == 0) {
            try out.append(try a.dupe(i32, path.items));
            return;
        }
        for (start..c.len) |i| {
            if (c[i] > left) continue;
            try path.append(c[i]);
            try comb(a, c, left - c[i], i, path, out);
            _ = path.pop();
        }
    }
};
