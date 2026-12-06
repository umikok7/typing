const std = @import("std");

pub const Solution = struct {
    pub fn singleNumber(nums: []const i32) i32 {
        var x: i32 = 0;
        for (nums) |n| x ^= n;
        return x;
    }
};
