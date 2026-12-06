const std = @import("std");

pub const Solution = struct {
    pub fn topKFrequent(allocator: std.mem.Allocator, nums: []const i32, k: usize) ![]i32 {
        const Pair = struct { key: i32, count: usize };
        var counts = std.AutoHashMap(i32, usize).init(allocator);
        defer counts.deinit();
        for (nums) |n| {
            const e = try counts.getOrPut(n);
            if (!e.found_existing) e.value_ptr.* = 0;
            e.value_ptr.* += 1;
        }
        var pairs = std.ArrayList(Pair).init(allocator);
        var it = counts.iterator();
        while (it.next()) |e| try pairs.append(.{ .key = e.key_ptr.*, .count = e.value_ptr.* });
        for (0..pairs.items.len) |i| {
            var best = i;
            for (i + 1..pairs.items.len) |j| if (pairs.items[j].count > pairs.items[best].count) {
                best = j;
            };
            std.mem.swap(Pair, &pairs.items[i], &pairs.items[best]);
        }
        const out = try allocator.alloc(i32, @min(k, pairs.items.len));
        for (out, 0..) |*v, i| v.* = pairs.items[i].key;
        return out;
    }
};
