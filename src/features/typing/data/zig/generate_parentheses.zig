const std = @import("std");

pub const Solution = struct {
    pub fn generateParenthesis(allocator: std.mem.Allocator, n: i32) ![][]const u8 {
        var out = std.ArrayList([]const u8).init(allocator);
        var buf = try allocator.alloc(u8, @intCast(n * 2));
        try genParen(allocator, n, n, 0, buf, &out);
        return out.toOwnedSlice();
    }
    fn genParen(a: std.mem.Allocator, l: i32, r: i32, pos: usize, b: []u8, out: *std.ArrayList([]const u8)) !void {
        if (l == 0 and r == 0) {
            try out.append(try a.dupe(u8, b));
            return;
        }
        if (l > 0) {
            b[pos] = '(';
            try genParen(a, l - 1, r, pos + 1, b, out);
        }
        if (r > l) {
            b[pos] = ')';
            try genParen(a, l, r - 1, pos + 1, b, out);
        }
    }
};
