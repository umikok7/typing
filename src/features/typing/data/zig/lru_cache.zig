const std = @import("std");

pub const Solution = struct {
    pub const LRUCache = struct {
        allocator: std.mem.Allocator,
        capacity: usize,
        keys: std.ArrayList(i32),
        values: std.ArrayList(i32),

        pub fn init(allocator: std.mem.Allocator, capacity: usize) LRUCache {
            return .{
                .allocator = allocator,
                .capacity = capacity,
                .keys = std.ArrayList(i32).init(allocator),
                .values = std.ArrayList(i32).init(allocator),
            };
        }

        pub fn get(self: *LRUCache, key: i32) i32 {
            for (self.keys.items, 0..) |current_key, index| {
                if (current_key == key) {
                    const value = self.values.items[index];
                    _ = self.keys.orderedRemove(index);
                    _ = self.values.orderedRemove(index);
                    self.keys.append(key) catch unreachable;
                    self.values.append(value) catch unreachable;
                    return value;
                }
            }
            return -1;
        }

        pub fn put(self: *LRUCache, key: i32, value: i32) void {
            for (self.keys.items, 0..) |current_key, index| {
                if (current_key == key) {
                    _ = self.keys.orderedRemove(index);
                    _ = self.values.orderedRemove(index);
                    break;
                }
            }
            if (self.capacity == 0) return;
            if (self.keys.items.len == self.capacity) {
                _ = self.keys.orderedRemove(0);
                _ = self.values.orderedRemove(0);
            }
            self.keys.append(key) catch unreachable;
            self.values.append(value) catch unreachable;
        }
    };
};
