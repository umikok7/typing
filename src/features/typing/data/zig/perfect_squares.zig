const std = @import("std");

pub const Solution = struct {
    pub fn numSquares(allocator: std.mem.Allocator, n: usize) !i32 {
        const dp = try allocator.alloc(i32, n + 1);
        @memset(dp, std.math.maxInt(i32));
        dp[0] = 0;
        for (1..n + 1) |i| {
            var s: usize = 1;
            while (s * s <= i) : (s += 1) dp[i] = @min(dp[i], dp[i - s * s] + 1);
        }
        return dp[n];
    }
};
