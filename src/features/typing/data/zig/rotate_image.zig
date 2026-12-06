const std = @import("std");

pub const Solution = struct {
    pub fn rotate(matrix: [][]i32) void {
        const n = matrix.len;
        for (0..n) |r| {
            for (r + 1..n) |c| std.mem.swap(i32, &matrix[r][c], &matrix[c][r]);
        }
        for (matrix) |row| std.mem.reverse(i32, row);
    }
};
