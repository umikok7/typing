const std = @import("std");

pub const Solution = struct {
    pub fn findKthLargest(nums: []i32, k: usize) i32 {
        std.mem.sort(i32, nums, {}, lessThanI32);
        return nums[nums.len - k];
    }
    fn lessThanI32(_: void, a: i32, b: i32) bool {
        return a < b;
    }
};
