const std = @import("std");

pub const Solution = struct {
    pub fn firstMissingPositive(nums: []i32) i32 {
        for (nums, 0..) |_, i| {
            while (nums[i] > 0 and nums[i] <= nums.len and nums[@intCast(nums[i] - 1)] != nums[i]) std.mem.swap(i32, &nums[i], &nums[@intCast(nums[i] - 1)]);
        }
        for (nums, 0..) |v, i| {
            if (v != i + 1) return @intCast(i + 1);
        }
        return @intCast(nums.len + 1);
    }
};
