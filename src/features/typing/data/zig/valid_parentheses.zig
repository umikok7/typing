const std = @import("std");

pub const Solution = struct {
    pub fn isValid(s: []const u8) bool {
        var stack = std.ArrayList(u8).init(std.heap.page_allocator);
        defer stack.deinit();
        for (s) |c| {
            if (c == '(' or c == '[' or c == '{') {
                stack.append(c) catch unreachable;
            } else {
                if (stack.items.len == 0) return false;
                const open = stack.pop();
                if (!((open == '(' and c == ')') or (open == '[' and c == ']') or (open == '{' and c == '}'))) return false;
            }
        }
        return stack.items.len == 0;
    }
};
