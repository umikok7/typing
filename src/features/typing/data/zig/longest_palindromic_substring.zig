const std = @import("std");

pub const Solution = struct {
    pub fn longestPalindrome(s: []const u8) []const u8 {
        if (s.len == 0) return s;
        var best_start: usize = 0;
        var best_len: usize = 1;
        var center: usize = 0;
        while (center < s.len) : (center += 1) {
            var left: isize = @intCast(center);
            var right: usize = center;
            while (left >= 0 and right < s.len and s[@intCast(left)] == s[right]) {
                const len = right - @as(usize, @intCast(left)) + 1;
                if (len > best_len) {
                    best_start = @intCast(left);
                    best_len = len;
                }
                left -= 1;
                right += 1;
            }
            left = @intCast(center);
            right = center + 1;
            while (left >= 0 and right < s.len and s[@intCast(left)] == s[right]) {
                const len = right - @as(usize, @intCast(left)) + 1;
                if (len > best_len) {
                    best_start = @intCast(left);
                    best_len = len;
                }
                left -= 1;
                right += 1;
            }
        }
        return s[best_start .. best_start + best_len];
    }
};
