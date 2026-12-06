const std = @import("std");

pub const Solution = struct {
    pub fn rotate(nums: []i32, k: i32) void {
        if (nums.len == 0) return;
        const shift = @as(usize, @intCast(@mod(k, @as(i32, @intCast(nums.len)))));
        std.mem.reverse(i32, nums);
        std.mem.reverse(i32, nums[0..shift]);
        std.mem.reverse(i32, nums[shift..]);
    }
};
