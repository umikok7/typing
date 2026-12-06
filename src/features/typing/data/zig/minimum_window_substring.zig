const std = @import("std");

pub const Solution = struct {
    pub fn minWindow(allocator: std.mem.Allocator, s: []const u8, t: []const u8) ![]const u8 {
        if (t.len == 0) return "";
        var need = [_]i32{0} ** 256;
        for (t) |c| need[c] += 1;
        var left: usize = 0;
        var missing = t.len;
        var best_start: usize = 0;
        var best = s.len + 1;
        for (s, 0..) |c, right| {
            if (need[c] > 0) missing -= 1;
            need[c] -= 1;
            while (missing == 0) {
                if (right - left + 1 < best) {
                    best = right - left + 1;
                    best_start = left;
                }
                need[s[left]] += 1;
                if (need[s[left]] > 0) missing += 1;
                left += 1;
            }
        }
        if (best > s.len) return "";
        return try allocator.dupe(u8, s[best_start .. best_start + best]);
    }
};
