const std = @import("std");

pub const Solution = struct {
    pub const MedianFinder = struct {
        values: std.ArrayList(i32),

        pub fn init(allocator: std.mem.Allocator) MedianFinder {
            return .{ .values = std.ArrayList(i32).init(allocator) };
        }

        pub fn addNum(self: *MedianFinder, value: i32) void {
            var index: usize = 0;
            while (index < self.values.items.len and self.values.items[index] < value) : (index += 1) {}
            self.values.insert(index, value) catch unreachable;
        }

        pub fn findMedian(self: *MedianFinder) f64 {
            const len = self.values.items.len;
            if (len % 2 == 1) return @floatFromInt(self.values.items[len / 2]);
            return (@as(f64, @floatFromInt(self.values.items[len / 2 - 1])) +
                @as(f64, @floatFromInt(self.values.items[len / 2]))) / 2;
        }
    };
};
