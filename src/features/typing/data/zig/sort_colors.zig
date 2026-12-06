const std = @import("std");

pub const Solution = struct {
    pub fn sortColors(nums: []i32) void {
        var low: usize = 0;
        var mid: usize = 0;
        var high = nums.len;
        while (mid < high) {
            if (nums[mid] == 0) {
                std.mem.swap(i32, &nums[low], &nums[mid]);
                low += 1;
                mid += 1;
            } else if (nums[mid] == 1) {
                mid += 1;
            } else {
                high -= 1;
                std.mem.swap(i32, &nums[mid], &nums[high]);
            }
        }
    }
};
