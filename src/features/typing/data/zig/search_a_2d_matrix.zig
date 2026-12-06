const std = @import("std");

pub const Solution = struct {
    pub fn searchMatrix(matrix: [][]const i32, target: i32) bool {
        const m = matrix.len;
        const n = matrix[0].len;
        var l: usize = 0;
        var r = m * n;
        while (l < r) {
            const mid = (l + r) / 2;
            const v = matrix[mid / n][mid % n];
            if (v == target) return true;
            if (v < target) l = mid + 1 else r = mid;
        }
        return false;
    }
};
