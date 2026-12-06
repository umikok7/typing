const std = @import("std");

pub const Solution = struct {
    pub fn coinChange(allocator: std.mem.Allocator, coins: []const i32, amount: usize) !i32 {
        const dp = try allocator.alloc(i32, amount + 1);
        @memset(dp, std.math.maxInt(i32));
        dp[0] = 0;
        for (1..amount + 1) |a| for (coins) |c| {
            if (c >= 0 and @as(usize, @intCast(c)) <= a and dp[a - @as(usize, @intCast(c))] != std.math.maxInt(i32)) dp[a] = @min(dp[a], dp[a - @as(usize, @intCast(c))] + 1);
        };
        return if (dp[amount] == std.math.maxInt(i32)) -1 else dp[amount];
    }
};
