const std = @import("std");

pub const Solution = struct {
    pub fn minSubArrayLen(nums: []const i32, target: i32) i32 {
        var left: usize = 0;
        var sum: i32 = 0;
        var best = nums.len + 1;
        for (nums, 0..) |v, right| {
            sum += v;
            while (sum >= target) {
                best = @min(best, right - left + 1);
                sum -= nums[left];
                left += 1;
            }
        }
        return if (best > nums.len) 0 else @intCast(best);
    }
};
