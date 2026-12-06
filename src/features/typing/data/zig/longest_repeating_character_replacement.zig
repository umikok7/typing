const std = @import("std");

pub const Solution = struct {
    pub fn characterReplacement(s: []const u8, k: usize) i32 {
        var count = [_]usize{0} ** 26;
        var left: usize = 0;
        var high: usize = 0;
        var best: usize = 0;
        for (s, 0..) |c, right| {
            const idx: usize = c - 'A';
            count[idx] += 1;
            high = @max(high, count[idx]);
            while (right - left + 1 - high > k) {
                count[s[left] - 'A'] -= 1;
                left += 1;
            }
            best = @max(best, right - left + 1);
        }
        return @intCast(best);
    }
};
