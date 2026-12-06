const std = @import("std");

pub const Solution = struct {
    pub fn threeSum(allocator: std.mem.Allocator, nums: []i32) ![][3]i32 {
        std.mem.sort(i32, nums, {}, lessThanI32);
        var out = std.ArrayList([3]i32).init(allocator);
        var i: usize = 0;
        while (i + 2 < nums.len) : (i += 1) {
            if (i > 0 and nums[i] == nums[i - 1]) continue;
            var l = i + 1;
            var r = nums.len - 1;
            while (l < r) {
                const sum = @as(i64, nums[i]) + nums[l] + nums[r];
                if (sum == 0) {
                    try out.append(.{ nums[i], nums[l], nums[r] });
                    l += 1;
                    r -= 1;
                    while (l < r and nums[l] == nums[l - 1]) l += 1;
                    while (l < r and nums[r] == nums[r + 1]) r -= 1;
                } else if (sum < 0) l += 1 else r -= 1;
            }
        }
        return out.toOwnedSlice();
    }
    fn lessThanI32(_: void, a: i32, b: i32) bool {
        return a < b;
    }
};
