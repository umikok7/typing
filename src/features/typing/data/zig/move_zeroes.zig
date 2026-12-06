const std = @import("std");

pub const Solution = struct {
    pub fn moveZeroes(nums: []i32) void {
        var write: usize = 0;
        for (nums) |n| if (n != 0) {
            nums[write] = n;
            write += 1;
        };
        @memset(nums[write..], 0);
    }
};
