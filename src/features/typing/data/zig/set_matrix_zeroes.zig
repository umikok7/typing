const std = @import("std");

pub const Solution = struct {
    pub fn setZeroes(matrix: [][]i32) void {
        const m = matrix.len;
        const n = matrix[0].len;
        var row = false;
        var col = false;
        for (0..m) |r| if (matrix[r][0] == 0) {
            col = true;
        };
        for (0..n) |c| if (matrix[0][c] == 0) {
            row = true;
        };
        for (1..m) |r| for (1..n) |c| if (matrix[r][c] == 0) {
            matrix[r][0] = 0;
            matrix[0][c] = 0;
        };
        for (1..m) |r| for (1..n) |c| if (matrix[r][0] == 0 or matrix[0][c] == 0) {
            matrix[r][c] = 0;
        };
        if (row) @memset(matrix[0], 0);
        if (col) for (0..m) |r| {
            matrix[r][0] = 0;
        };
    }
};
