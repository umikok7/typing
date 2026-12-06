const std = @import("std");

pub const Solution = struct {
    pub fn search(nums: []const i32, target: i32) i32 {
        var l: usize = 0;
        var r = nums.len;
        while (l < r) {
            const m = (l + r) / 2;
            if (nums[m] == target) return @intCast(m);
            if (nums[l] <= nums[m]) {
                if (nums[l] <= target and target < nums[m]) r = m else l = m + 1;
            } else {
                if (nums[m] < target and target <= nums[r - 1]) l = m + 1 else r = m;
            }
        }
        return -1;
    }
};
