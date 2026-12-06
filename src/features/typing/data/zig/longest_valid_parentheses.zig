const std = @import("std");

pub const Solution = struct {
    pub fn longestValidParentheses(allocator: std.mem.Allocator, s: []const u8) !i32 {
        var st = std.ArrayList(isize).init(allocator);
        defer st.deinit();
        try st.append(-1);
        var best: usize = 0;
        for (s, 0..) |c, i| {
            if (c == '(') {
                try st.append(@intCast(i));
            } else {
                _ = st.pop();
                if (st.items.len == 0) try st.append(@intCast(i)) else best = @max(best, i - @as(usize, @intCast(st.items[st.items.len - 1])));
            }
        }
        return @intCast(best);
    }
};
