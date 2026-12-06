const std = @import("std");

pub const Solution = struct {
    pub fn exist(board: [][]u8, word: []const u8) bool {
        for (board, 0..) |row, r| for (row, 0..) |_, c| if (searchWord(board, word, r, c, 0)) {
            return true;
        };
        return false;
    }
    fn searchWord(b: [][]u8, w: []const u8, r: usize, c: usize, i: usize) bool {
        if (i == w.len) return true;
        if (r >= b.len or c >= b[0].len or b[r][c] != w[i]) return false;
        const old = b[r][c];
        b[r][c] = '#';
        const found = (r > 0 and searchWord(b, w, r - 1, c, i + 1)) or (c > 0 and searchWord(b, w, r, c - 1, i + 1)) or (r + 1 < b.len and searchWord(b, w, r + 1, c, i + 1)) or (c + 1 < b[0].len and searchWord(b, w, r, c + 1, i + 1));
        b[r][c] = old;
        return found;
    }
};
