const std = @import("std");

pub const Solution = struct {
    pub fn merge(allocator: std.mem.Allocator, intervals: [][2]i32) ![][2]i32 {
        std.mem.sort([2]i32, intervals, {}, lessInterval);
        var out = std.ArrayList([2]i32).init(allocator);
        for (intervals) |v| {
            if (out.items.len == 0 or out.items[out.items.len - 1][1] < v[0]) try out.append(v) else out.items[out.items.len - 1][1] = @max(out.items[out.items.len - 1][1], v[1]);
        }
        return out.toOwnedSlice();
    }
    fn lessInterval(_: void, a: [2]i32, b: [2]i32) bool {
        return a[0] < b[0];
    }
};
