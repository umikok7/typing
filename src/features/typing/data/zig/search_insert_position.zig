const std = @import("std");

pub const Solution = struct {
    pub fn searchInsert(nums: []const i32, target: i32) i32 {
        var l: usize = 0;
        var r = nums.len;
        while (l < r) {
            const m = (l + r) / 2;
            if (nums[m] < target) l = m + 1 else r = m;
        }
        return @intCast(l);
    }
};
