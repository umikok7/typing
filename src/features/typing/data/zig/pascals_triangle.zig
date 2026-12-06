const std = @import("std");

pub const Solution = struct {
    pub fn generate(allocator: std.mem.Allocator, n: usize) ![][]i32 {
        var rows = std.ArrayList([]i32).init(allocator);
        for (0..n) |i| {
            const row = try allocator.alloc(i32, i + 1);
            @memset(row, 1);
            if (i > 1) for (1..i) |j| row[j] = rows.items[i - 1][j - 1] + rows.items[i - 1][j];
            try rows.append(row);
        }
        return rows.toOwnedSlice();
    }
};
