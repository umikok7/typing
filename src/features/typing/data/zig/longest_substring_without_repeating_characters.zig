const std = @import("std");

pub const Solution = struct {
    pub fn lengthOfLongestSubstring(s: []const u8) i32 {
        var last = [_]i32{-1} ** 256;
        var left: i32 = 0;
        var best: i32 = 0;
        for (s, 0..) |c, i| {
            const idx: usize = c;
            left = @max(left, last[idx] + 1);
            best = @max(best, @as(i32, @intCast(i + 1)) - left);
            last[idx] = @intCast(i);
        }
        return best;
    }
};
