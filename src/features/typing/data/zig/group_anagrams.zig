const std = @import("std");

pub const Solution = struct {
    pub fn groupAnagrams(allocator: std.mem.Allocator, strs: [][]const u8) ![][][]const u8 {
        var groups = std.StringHashMap(std.ArrayList([]const u8)).init(allocator);
        var it = strs;
        for (it) |s| {
            const key = try allocator.dupe(u8, s);
            std.mem.sort(u8, key, {}, lessU8);
            const entry = try groups.getOrPut(key);
            if (!entry.found_existing) entry.value_ptr.* = std.ArrayList([]const u8).init(allocator);
            try entry.value_ptr.append(s);
        }
        var out = std.ArrayList([][]const u8).init(allocator);
        var vals = groups.valueIterator();
        while (vals.next()) |v| try out.append(try v.toOwnedSlice());
        return out.toOwnedSlice();
    }
    fn lessU8(_: void, a: u8, b: u8) bool {
        return a < b;
    }
};
