const std = @import("std");

pub const Solution = struct {
    pub fn largestRectangleArea(allocator: std.mem.Allocator, h: []const i32) !i32 {
        var stack = std.ArrayList(isize).init(allocator);
        defer stack.deinit();
        var best: i32 = 0;
        for (0..h.len + 1) |i| {
            const cur = if (i == h.len) 0 else h[i];
            while (stack.items.len > 0 and h[@intCast(stack.items[stack.items.len - 1])] > cur) {
                const height = h[@intCast(stack.pop())];
                const left = if (stack.items.len == 0) 0 else @as(usize, @intCast(stack.items[stack.items.len - 1] + 1));
                best = @max(best, height * @as(i32, @intCast(i - left)));
            }
            try stack.append(@intCast(i));
        }
        return best;
    }
};
