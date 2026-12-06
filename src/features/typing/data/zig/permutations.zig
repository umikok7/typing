const std = @import("std");

pub const Solution = struct {
    pub fn permute(allocator: std.mem.Allocator, nums: []const i32) ![][]i32 {
        var out = std.ArrayList([]i32).init(allocator);
        var path = std.ArrayList(i32).init(allocator);
        const used = try allocator.alloc(bool, nums.len);
        @memset(used, false);
        try perm(allocator, nums, used, &path, &out);
        return out.toOwnedSlice();
    }
    fn perm(a: std.mem.Allocator, n: []const i32, u: []bool, p: *std.ArrayList(i32), o: *std.ArrayList([]i32)) !void {
        if (p.items.len == n.len) {
            try o.append(try a.dupe(i32, p.items));
            return;
        }
        for (n, 0..) |v, i| {
            if (!u[i]) {
                u[i] = true;
                try p.append(v);
                try perm(a, n, u, p, o);
                _ = p.pop();
                u[i] = false;
            }
        }
    }
};
