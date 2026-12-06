const std = @import("std");

pub const Solution = struct {
    pub fn canPartition(allocator: std.mem.Allocator, nums: []const i32) !bool {
        var sum: i32 = 0;
        for (nums) |n| sum += n;
        if (@mod(sum, 2) != 0) return false;
        const target: usize = @intCast(@divTrunc(sum, 2));
        const dp = try allocator.alloc(bool, target + 1);
        @memset(dp, false);
        dp[0] = true;
        for (nums) |n| {
            var s = target + 1;
            while (s > 0) {
                s -= 1;
                if (s >= @as(usize, @intCast(n))) dp[s] = dp[s] or dp[s - @as(usize, @intCast(n))];
            }
        }
        return dp[target];
    }
};
