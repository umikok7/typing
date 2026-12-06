const std = @import("std");

pub const Solution = struct {
    pub fn jump(nums: []const i32) i32 {
        if (nums.len <= 1) return 0;
        var end: usize = 0;
        var far: usize = 0;
        var steps: i32 = 0;
        for (0..nums.len - 1) |i| {
            far = @max(far, i + @as(usize, @intCast(nums[i])));
            if (i == end) {
                steps += 1;
                end = far;
            }
        }
        return steps;
    }
};
