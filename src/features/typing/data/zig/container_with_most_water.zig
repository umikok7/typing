const std = @import("std");

pub const Solution = struct {
    pub fn maxArea(height: []const i32) i32 {
        if (height.len < 2) return 0;
        var left: usize = 0;
        var right = height.len - 1;
        var best: i32 = 0;
        while (left < right) {
            const area = @as(i32, @intCast(right - left)) * @min(height[left], height[right]);
            best = @max(best, area);
            if (height[left] < height[right]) left += 1 else right -= 1;
        }
        return best;
    }
};
