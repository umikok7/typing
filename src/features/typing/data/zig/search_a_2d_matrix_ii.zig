const std = @import("std");

pub const Solution = struct {
    pub fn searchMatrix(matrix: [][]const i32, target: i32) bool {
        var r: usize = 0;
        var c = matrix[0].len;
        while (r < matrix.len and c > 0) {
            c -= 1;
            const v = matrix[r][c];
            if (v == target) return true;
            if (v > target) continue;
            r += 1;
        }
        return false;
    }
};
