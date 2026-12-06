const std = @import("std");

pub const Solution = struct {
    pub fn findMin(nums: []const i32) i32 {
        var l: usize = 0;
        var r = nums.len - 1;
        while (l < r) {
            const m = (l + r) / 2;
            if (nums[m] > nums[r]) l = m + 1 else r = m;
        }
        return nums[l];
    }
};
