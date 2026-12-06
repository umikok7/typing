const std = @import("std");

pub const Solution = struct {
    pub fn maxProfit(prices: []const i32) i32 {
        var low = std.math.maxInt(i32);
        var best: i32 = 0;
        for (prices) |p| {
            low = @min(low, p);
            best = @max(best, p - low);
        }
        return best;
    }
};
