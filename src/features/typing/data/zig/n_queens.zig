const std = @import("std");

pub const Solution = struct {
    pub fn solveNQueens(allocator: std.mem.Allocator, n: usize) ![][][]const u8 {
        var out = std.ArrayList([][]const u8).init(allocator);
        const cols = try allocator.alloc(bool, n);
        const d1 = try allocator.alloc(bool, 2 * n);
        const d2 = try allocator.alloc(bool, 2 * n);
        @memset(cols, false);
        @memset(d1, false);
        @memset(d2, false);
        const board = try allocator.alloc(u8, n * n);
        @memset(board, '.');
        try queen(allocator, n, 0, cols, d1, d2, board, &out);
        return out.toOwnedSlice();
    }
    fn queen(a: std.mem.Allocator, n: usize, r: usize, c: []bool, d1: []bool, d2: []bool, b: []u8, o: *std.ArrayList([][]const u8)) !void {
        if (r == n) {
            const rows = try a.alloc([]const u8, n);
            for (0..n) |i| rows[i] = try a.dupe(u8, b[i * n .. (i + 1) * n]);
            try o.append(rows);
            return;
        }
        for (0..n) |x| {
            const p = r + n - 1 - x;
            const q = r + x;
            if (!c[x] and !d1[p] and !d2[q]) {
                c[x] = true;
                d1[p] = true;
                d2[q] = true;
                b[r * n + x] = 'Q';
                try queen(a, n, r + 1, c, d1, d2, b, o);
                b[r * n + x] = '.';
                c[x] = false;
                d1[p] = false;
                d2[q] = false;
            }
        }
    }
};
