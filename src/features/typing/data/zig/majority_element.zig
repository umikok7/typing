const std = @import("std");

pub const Solution = struct {
    pub fn majorityElement(nums: []const i32) i32 {
        var candidate = nums[0];
        var count: i32 = 0;
        for (nums) |n| {
            if (count == 0) candidate = n;
            if (n == candidate) count += 1 else count -= 1;
        }
        return candidate;
    }
};
