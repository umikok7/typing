const std = @import("std");

pub const Solution = struct {
    pub fn findMedianSortedArrays(a: []const i32, b: []const i32) f64 {
        var x = a;
        var y = b;
        if (x.len > y.len) {
            x = b;
            y = a;
        }
        var lo: usize = 0;
        var hi = x.len;
        while (lo <= hi) {
            const i = (lo + hi) / 2;
            const j = (x.len + y.len + 1) / 2 - i;
            const xl = if (i == 0) std.math.minInt(i32) else x[i - 1];
            const xr = if (i == x.len) std.math.maxInt(i32) else x[i];
            const yl = if (j == 0) std.math.minInt(i32) else y[j - 1];
            const yr = if (j == y.len) std.math.maxInt(i32) else y[j];
            if (xl <= yr and yl <= xr) {
                const left = @max(xl, yl);
                if ((x.len + y.len) % 2 == 1) return @floatFromInt(left);
                return (@as(f64, @floatFromInt(left)) + @as(f64, @floatFromInt(@min(xr, yr)))) / 2.0;
            }
            if (xl > yr) hi = i - 1 else lo = i + 1;
        }
        return 0;
    }
};
