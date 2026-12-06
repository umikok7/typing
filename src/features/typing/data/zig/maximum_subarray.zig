const std = @import("std");

pub const Solution = struct {
    pub fn maxSubArray(nums: []const i32) i32 {
        var cur = nums[0];
        var best = cur;
        for (nums[1..]) |v| {
            cur = @max(v, cur + v);
            best = @max(best, cur);
        }
        return best;
    }
};
