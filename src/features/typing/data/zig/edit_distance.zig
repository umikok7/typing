const std = @import("std");

pub const Solution = struct {
    pub fn minDistance(allocator: std.mem.Allocator, a: []const u8, b: []const u8) !i32 {
        var dp = try allocator.alloc(i32, (a.len + 1) * (b.len + 1));
        for (0..a.len + 1) |i| dp[i * (b.len + 1)] = @intCast(i);
        for (0..b.len + 1) |j| dp[j] = @intCast(j);
        for (1..a.len + 1) |i| for (1..b.len + 1) |j| {
            const k = i * (b.len + 1) + j;
            dp[k] = if (a[i - 1] == b[j - 1]) dp[(i - 1) * (b.len + 1) + j - 1] else 1 + @min(dp[(i - 1) * (b.len + 1) + j - 1], @min(dp[(i - 1) * (b.len + 1) + j], dp[i * (b.len + 1) + j - 1]));
        };
        return dp[a.len * (b.len + 1) + b.len];
    }
};
