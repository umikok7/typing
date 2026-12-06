const std = @import("std");

pub const Solution = struct {
    pub fn wordBreak(allocator: std.mem.Allocator, s: []const u8, words: [][]const u8) !bool {
        const dp = try allocator.alloc(bool, s.len + 1);
        @memset(dp, false);
        dp[0] = true;
        for (1..s.len + 1) |i| for (words) |w| {
            if (w.len <= i and dp[i - w.len] and std.mem.eql(u8, s[i - w.len .. i], w)) {
                dp[i] = true;
                break;
            }
        };
        return dp[s.len];
    }
};
