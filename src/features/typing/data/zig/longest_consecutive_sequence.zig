const std = @import("std");

pub const Solution = struct {
    pub fn longestConsecutive(allocator: std.mem.Allocator, nums: []const i32) !i32 {
        var set = std.AutoHashMap(i32, void).init(allocator);
        defer set.deinit();
        for (nums) |n| try set.put(n, {});
        var best: i32 = 0;
        for (nums) |n| {
            if (!set.contains(n - 1)) {
                var x = n;
                var len: i32 = 1;
                while (set.contains(x + 1)) {
                    x += 1;
                    len += 1;
                }
                best = @max(best, len);
            }
        }
        return best;
    }
};
