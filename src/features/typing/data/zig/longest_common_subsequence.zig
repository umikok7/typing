const std = @import("std");

pub const Solution = struct {
    pub fn longestCommonSubsequence(a: std.mem.Allocator, x: []const u8, y: []const u8) !i32 {
        const cols = y.len + 1;
        const dp = try a.alloc(i32, (x.len + 1) * cols);
        @memset(dp, 0);
        for (1..x.len + 1) |i| for (1..y.len + 1) |j| {
            const k = i * cols + j;
            dp[k] = if (x[i - 1] == y[j - 1]) dp[(i - 1) * cols + j - 1] + 1 else @max(dp[(i - 1) * cols + j], dp[i * cols + j - 1]);
        };
        return dp[x.len * cols + y.len];
    }
};
