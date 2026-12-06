const std = @import("std");

pub const Solution = struct {
    pub fn trap(height: []const i32) i32 {
        if (height.len < 3) return 0;
        var l: usize = 0;
        var r = height.len - 1;
        var lm: i32 = 0;
        var rm: i32 = 0;
        var water: i32 = 0;
        while (l < r) {
            if (height[l] < height[r]) {
                lm = @max(lm, height[l]);
                water += lm - height[l];
                l += 1;
            } else {
                rm = @max(rm, height[r]);
                water += rm - height[r];
                r -= 1;
            }
        }
        return water;
    }
};
