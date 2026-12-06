const std = @import("std");

pub const Solution = struct {
    pub fn numIslands(grid: [][]u8) i32 {
        if (grid.len == 0) return 0;
        var count: i32 = 0;
        for (grid, 0..) |row, r| for (row, 0..) |_, c| if (grid[r][c] == '1') {
            count += 1;
            islandDfs(grid, r, c);
        };
        return count;
    }
    fn islandDfs(g: [][]u8, r: usize, c: usize) void {
        if (r >= g.len or c >= g[0].len or g[r][c] != '1') return;
        g[r][c] = '0';
        if (r > 0) islandDfs(g, r - 1, c);
        if (c > 0) islandDfs(g, r, c - 1);
        if (r + 1 < g.len) islandDfs(g, r + 1, c);
        if (c + 1 < g[0].len) islandDfs(g, r, c + 1);
    }
};
