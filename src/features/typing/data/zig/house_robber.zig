const std = @import("std");

pub const Solution = struct {
    pub fn rob(nums: []const i32) i32 {
        var prev: i32 = 0;
        var cur: i32 = 0;
        for (nums) |n| {
            const next = @max(cur, prev + n);
            prev = cur;
            cur = next;
        }
        return cur;
    }
};
