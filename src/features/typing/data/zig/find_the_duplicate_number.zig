const std = @import("std");

pub const Solution = struct {
    pub fn findDuplicate(nums: []const i32) i32 {
        var slow: usize = @intCast(nums[0]);
        var fast: usize = @intCast(nums[@intCast(nums[0])]);
        while (slow != fast) {
            slow = @intCast(nums[slow]);
            fast = @intCast(nums[@intCast(nums[fast])]);
        }
        var p: usize = 0;
        while (p != slow) {
            p = @intCast(nums[p]);
            slow = @intCast(nums[slow]);
        }
        return @intCast(p);
    }
};
