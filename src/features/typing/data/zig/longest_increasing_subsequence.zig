const std = @import("std");

pub const Solution = struct {
    pub fn lengthOfLIS(allocator: std.mem.Allocator, nums: []const i32) !i32 {
        const tails = try allocator.alloc(i32, nums.len);
        var size: usize = 0;
        for (nums) |x| {
            var l: usize = 0;
            var r = size;
            while (l < r) {
                const m = (l + r) / 2;
                if (tails[m] < x) l = m + 1 else r = m;
            }
            tails[l] = x;
            if (l == size) size += 1;
        }
        return @intCast(size);
    }
};
