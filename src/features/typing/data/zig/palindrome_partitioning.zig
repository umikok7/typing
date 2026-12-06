const std = @import("std");

pub const Solution = struct {
    pub fn partition(allocator: std.mem.Allocator, s: []const u8) ![][][]const u8 {
        var out = std.ArrayList([][]const u8).init(allocator);
        var path = std.ArrayList([]const u8).init(allocator);
        try palParts(allocator, s, 0, &path, &out);
        return out.toOwnedSlice();
    }
    fn palParts(a: std.mem.Allocator, s: []const u8, i: usize, p: *std.ArrayList([]const u8), o: *std.ArrayList([][]const u8)) !void {
        if (i == s.len) {
            try o.append(try a.dupe([]const u8, p.items));
            return;
        }
        for (i + 1..s.len + 1) |j| {
            if (isPal(s[i..j])) {
                try p.append(s[i..j]);
                try palParts(a, s, j, p, o);
                _ = p.pop();
            }
        }
    }
    fn isPal(s: []const u8) bool {
        var l: usize = 0;
        var r = s.len;
        while (l < r) {
            r -= 1;
            if (s[l] != s[r]) return false;
            l += 1;
        }
        return true;
    }
};
