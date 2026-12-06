const std = @import("std");

pub const Solution = struct {
    pub fn nextPermutation(nums: []i32) void {
        if (nums.len < 2) return;
        var i: isize = @intCast(nums.len) - 2;
        while (i >= 0 and nums[@intCast(i)] >= nums[@intCast(i + 1)]) : (i -= 1) {}
        if (i >= 0) {
            var j = nums.len - 1;
            while (nums[j] <= nums[@intCast(i)]) j -= 1;
            std.mem.swap(i32, &nums[@intCast(i)], &nums[j]);
        }
        std.mem.reverse(i32, nums[@intCast(i + 1)..]);
    }
};
