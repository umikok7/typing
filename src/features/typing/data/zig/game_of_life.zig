const std = @import("std");

pub const Solution = struct {
    pub fn gameOfLife(board: [][]i32) void {
        const rows = board.len;
        const cols = board[0].len;
        for (0..rows) |row| for (0..cols) |col| {
            var live: i32 = 0;
            for (0..3) |delta_row| for (0..3) |delta_col| {
                const neighbor_row = @as(isize, @intCast(row)) + @as(isize, @intCast(delta_row)) - 1;
                const neighbor_col = @as(isize, @intCast(col)) + @as(isize, @intCast(delta_col)) - 1;
                if ((delta_row != 1 or delta_col != 1) and neighbor_row >= 0 and neighbor_col >= 0 and
                    neighbor_row < rows and neighbor_col < cols and
                    (board[@intCast(neighbor_row)][@intCast(neighbor_col)] & 1) == 1)
                {
                    live += 1;
                }
            };
            if ((board[row][col] & 1) == 1) {
                if (live == 2 or live == 3) board[row][col] |= 2;
            } else if (live == 3) {
                board[row][col] |= 2;
            }
        };
        for (board) |line| for (line) |*cell| cell.* = @intCast(cell.* >> 1);
    }
};
