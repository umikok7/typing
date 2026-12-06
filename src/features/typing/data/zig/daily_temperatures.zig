const std = @import("std");

pub const Solution = struct {
    pub fn dailyTemperatures(allocator: std.mem.Allocator, t: []const i32) ![]i32 {
        const out = try allocator.alloc(i32, t.len);
        @memset(out, 0);
        var stack = std.ArrayList(usize).init(allocator);
        defer stack.deinit();
        for (t, 0..) |v, i| {
            while (stack.items.len > 0 and v > t[stack.items[stack.items.len - 1]]) {
                const j = stack.pop();
                out[j] = @intCast(i - j);
            }
            try stack.append(i);
        }
        return out;
    }
};
