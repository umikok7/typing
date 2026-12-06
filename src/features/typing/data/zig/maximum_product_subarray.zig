const std = @import("std");

pub const Solution = struct {
    pub fn maxProduct(nums: []const i32) i32 {
        var hi = nums[0];
        var lo = nums[0];
        var best = nums[0];
        for (nums[1..]) |n| {
            if (n < 0) std.mem.swap(i32, &hi, &lo);
            hi = @max(n, hi * n);
            lo = @min(n, lo * n);
            best = @max(best, hi);
        }
        return best;
    }
};
