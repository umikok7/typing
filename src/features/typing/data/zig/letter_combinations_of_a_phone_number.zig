const std = @import("std");

pub const Solution = struct {
    pub fn letterCombinations(allocator: std.mem.Allocator, digits: []const u8) ![][]const u8 {
        if (digits.len == 0) return try allocator.alloc([]const u8, 0);
        const keys = [_][]const u8{ "", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz" };
        var out = std.ArrayList([]const u8).init(allocator);
        var buf = try allocator.alloc(u8, digits.len);
        try combinations(allocator, digits, 0, buf, &out, &keys);
        return out.toOwnedSlice();
    }
    fn combinations(a: std.mem.Allocator, d: []const u8, i: usize, b: []u8, out: *std.ArrayList([]const u8), keys: *const [10][]const u8) !void {
        if (i == d.len) {
            try out.append(try a.dupe(u8, b));
            return;
        }
        const letters = keys[d[i] - '0'];
        for (letters) |c| {
            b[i] = c;
            try combinations(a, d, i + 1, b, out, keys);
        }
    }
};
