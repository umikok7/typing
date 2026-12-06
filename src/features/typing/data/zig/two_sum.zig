const std = @import("std");

pub const Solution = struct {
    pub fn twoSum(allocator: std.mem.Allocator, nums: []const i32, target: i32) ![]i32 {
        var seen = std.AutoHashMap(i32, usize).init(allocator);
        defer seen.deinit();
        for (nums, 0..) |n, i| {
            if (seen.get(target - n)) |j| {
                const out = try allocator.alloc(i32, 2);
                out[0] = @intCast(j);
                out[1] = @intCast(i);
                return out;
            }
            try seen.put(n, i);
        }
        return try allocator.alloc(i32, 0);
    }
};
