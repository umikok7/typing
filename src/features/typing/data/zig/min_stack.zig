const std = @import("std");

pub const Solution = struct {
    pub const MinStack = struct {
        values: std.ArrayList(i32),
        mins: std.ArrayList(i32),

        pub fn init(allocator: std.mem.Allocator) MinStack {
            return .{
                .values = std.ArrayList(i32).init(allocator),
                .mins = std.ArrayList(i32).init(allocator),
            };
        }

        pub fn push(self: *MinStack, value: i32) void {
            self.values.append(value) catch unreachable;
            self.mins.append(if (self.mins.items.len == 0) value else @min(value, self.getMin())) catch unreachable;
        }

        pub fn pop(self: *MinStack) void {
            _ = self.values.pop();
            _ = self.mins.pop();
        }

        pub fn top(self: *MinStack) i32 {
            return self.values.items[self.values.items.len - 1];
        }

        pub fn getMin(self: *MinStack) i32 {
            return self.mins.items[self.mins.items.len - 1];
        }
    };
};
