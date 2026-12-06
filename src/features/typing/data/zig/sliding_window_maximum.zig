const std = @import("std");

pub const Solution = struct {
    pub fn maxSlidingWindow(a: std.mem.Allocator, nums: []const i32, k: usize) ![]i32 {
        var dq = std.ArrayList(usize).init(a);
        var out = std.ArrayList(i32).init(a);
        for (nums, 0..) |v, i| {
            while (dq.items.len > 0 and dq.items[0] + k <= i) _ = dq.orderedRemove(0);
            while (dq.items.len > 0 and nums[dq.items[dq.items.len - 1]] <= v) _ = dq.pop();
            try dq.append(i);
            if (i + 1 >= k) try out.append(nums[dq.items[0]]);
        }
        return out.toOwnedSlice();
    }
};
