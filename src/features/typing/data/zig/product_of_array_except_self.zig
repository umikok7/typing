const std = @import("std");

pub const Solution = struct {
    pub fn productExceptSelf(allocator: std.mem.Allocator, nums: []const i32) ![]i32 {
        const out = try allocator.alloc(i32, nums.len);
        var p: i32 = 1;
        for (nums, 0..) |_, i| {
            out[i] = p;
            p *= nums[i];
        }
        p = 1;
        var i = nums.len;
        while (i > 0) {
            i -= 1;
            out[i] *= p;
            p *= nums[i];
        }
        return out;
    }
};
