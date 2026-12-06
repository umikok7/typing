const std = @import("std");

pub const Solution = struct {
    pub fn orangesRotting(a: std.mem.Allocator, grid: [][]i32) !i32 {
        const m = grid.len;
        const n = grid[0].len;
        var q = std.ArrayList([2]usize).init(a);
        var fresh: usize = 0;
        for (grid, 0..) |row, r| for (row, 0..) |v, c| {
            if (v == 2) try q.append(.{ r, c }) else if (v == 1) fresh += 1;
        };
        var minutes: i32 = 0;
        var start: usize = 0;
        while (start < q.items.len and fresh > 0) {
            const end = q.items.len;
            for (start..end) |i| {
                const p = q.items[i];
                const dirs = [_][2]isize{ .{ 1, 0 }, .{ -1, 0 }, .{ 0, 1 }, .{ 0, -1 } };
                for (dirs) |d| {
                    const y = @as(isize, @intCast(p[0])) + d[0];
                    const x = @as(isize, @intCast(p[1])) + d[1];
                    if (y >= 0 and x >= 0 and y < m and x < n and grid[@intCast(y)][@intCast(x)] == 1) {
                        grid[@intCast(y)][@intCast(x)] = 2;
                        fresh -= 1;
                        try q.append(.{ @intCast(y), @intCast(x) });
                    }
                }
            }
            start = end;
            minutes += 1;
        }
        return if (fresh == 0) minutes else -1;
    }
};
