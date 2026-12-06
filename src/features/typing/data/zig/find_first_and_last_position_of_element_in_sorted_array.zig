const std = @import("std");

pub const Solution = struct {
    pub fn searchRange(a: std.mem.Allocator, nums: []const i32, target: i32) ![]i32 {
        const out = try a.alloc(i32, 2);
        var l: usize = 0;
        var r = nums.len;
        while (l < r) {
            const m = (l + r) / 2;
            if (nums[m] < target) l = m + 1 else r = m;
        }
        if (l == nums.len or nums[l] != target) {
            out[0] = -1;
            out[1] = -1;
            return out;
        }
        out[0] = @intCast(l);
        r = nums.len;
        while (l < r) {
            const m = (l + r) / 2;
            if (nums[m] <= target) l = m + 1 else r = m;
        }
        out[1] = @intCast(l - 1);
        return out;
    }
};
