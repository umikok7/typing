const std = @import("std");

pub const Solution = struct {
    pub fn spiralOrder(allocator: std.mem.Allocator, m: [][]const i32) ![]i32 {
        var out = std.ArrayList(i32).init(allocator);
        if (m.len == 0) return out.toOwnedSlice();
        var top: usize = 0;
        var bottom = m.len;
        var left: usize = 0;
        var right = m[0].len;
        while (top < bottom and left < right) {
            for (left..right) |c| try out.append(m[top][c]);
            top += 1;
            if (top >= bottom) break;
            var r = top;
            while (r < bottom) : (r += 1) try out.append(m[r][right - 1]);
            right -= 1;
            if (left >= right) break;
            var c = right;
            while (c > left) {
                c -= 1;
                try out.append(m[bottom - 1][c]);
            }
            bottom -= 1;
            if (top >= bottom) break;
            var y = bottom;
            while (y > top) {
                y -= 1;
                try out.append(m[y][left]);
            }
            left += 1;
        }
        return out.toOwnedSlice();
    }
};
