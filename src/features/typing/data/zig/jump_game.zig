const std = @import("std");

pub const Solution = struct {
    pub fn canJump(nums: []const i32) bool {
        var reach: usize = 0;
        for (nums, 0..) |v, i| {
            if (i > reach) return false;
            reach = @max(reach, i + @as(usize, @intCast(v)));
            if (reach >= nums.len - 1) return true;
        }
        return true;
    }
};
