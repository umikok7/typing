const std = @import("std");

pub const Solution = struct {
    pub fn uniquePaths(m: i32, n: i32) i32 {
        var dp = [_]i32{1} ** 101;
        for (0..@intCast(m)) |_| {
            for (1..@intCast(n)) |c| dp[c] += dp[c - 1];
        }
        return dp[@intCast(n - 1)];
    }
};
