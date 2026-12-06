const std = @import("std");

pub const Solution = struct {
    pub fn subarraySum(allocator: std.mem.Allocator, nums: []const i32, k: i32) !i32 {
        var counts = std.AutoHashMap(i32, i32).init(allocator);
        defer counts.deinit();
        try counts.put(0, 1);
        var sum: i32 = 0;
        var answer: i32 = 0;
        for (nums) |v| {
            sum += v;
            answer += counts.get(sum - k) orelse 0;
            const e = try counts.getOrPut(sum);
            if (!e.found_existing) e.value_ptr.* = 0;
            e.value_ptr.* += 1;
        }
        return answer;
    }
};
