const std = @import("std");

pub const Solution = struct {
    pub fn partitionLabels(allocator: std.mem.Allocator, s: []const u8) ![]i32 {
        var last = [_]usize{0} ** 26;
        for (s, 0..) |c, i| last[c - 'a'] = i;
        var out = std.ArrayList(i32).init(allocator);
        var start: usize = 0;
        var end: usize = 0;
        for (s, 0..) |c, i| {
            end = @max(end, last[c - 'a']);
            if (i == end) {
                try out.append(@intCast(end - start + 1));
                start = i + 1;
            }
        }
        return out.toOwnedSlice();
    }
};
