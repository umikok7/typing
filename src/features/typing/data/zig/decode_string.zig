const std = @import("std");

pub const Solution = struct {
    pub fn decodeString(a: std.mem.Allocator, s: []const u8) ![]const u8 {
        var counts = std.ArrayList(usize).init(a);
        var prefixes = std.ArrayList([]const u8).init(a);
        var cur = std.ArrayList(u8).init(a);
        var n: usize = 0;
        for (s) |c| {
            if (std.ascii.isDigit(c)) {
                n = n * 10 + c - '0';
            } else if (c == '[') {
                try counts.append(n);
                try prefixes.append(try a.dupe(u8, cur.items));
                cur.clearRetainingCapacity();
                n = 0;
            } else if (c == ']') {
                const times = counts.pop();
                const prefix = prefixes.pop();
                var next = std.ArrayList(u8).init(a);
                try next.appendSlice(prefix);
                for (0..times) |_| try next.appendSlice(cur.items);
                cur = next;
            } else try cur.append(c);
        }
        return cur.toOwnedSlice();
    }
};
