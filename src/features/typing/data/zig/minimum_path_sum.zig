const std = @import("std");

pub const Solution = struct {
    pub fn minPathSum(grid: [][]const i32) i32 {
        const m = grid.len;
        const n = grid[0].len;
        var dp = [_]i32{std.math.maxInt(i32)} ** 201;
        dp[0] = 0;
        for (0..m) |r| {
            for (0..n) |c| dp[c] = @min(dp[c], if (c > 0) dp[c - 1] else std.math.maxInt(i32)) + grid[r][c];
        }
        return dp[n - 1];
    }
};
