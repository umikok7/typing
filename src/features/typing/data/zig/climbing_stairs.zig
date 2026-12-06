const std = @import("std");

pub const Solution = struct {
    pub fn climbStairs(n: i32) i32 {
        if (n <= 2) return n;
        var a: i32 = 1;
        var b: i32 = 2;
        for (3..@intCast(n + 1)) |_| {
            const c = a + b;
            a = b;
            b = c;
        }
        return b;
    }
};
