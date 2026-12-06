impl Solution {
    pub fn game_of_life(board: &mut Vec<Vec<i32>>) {
        let (m,n) = (board.len(), board[0].len()); let old = board.clone();
        for r in 0..m { for c in 0..n {
            let mut live = 0;
            for dr in -1i32..=1 { for dc in -1i32..=1 { if dr != 0 || dc != 0 {
                let (y,x)=(r as i32+dr,c as i32+dc);
                if y>=0 && y<m as i32 && x>=0 && x<n as i32 { live += old[y as usize][x as usize]; }
            }}}
            board[r][c] = if old[r][c]==1 && (live==2 || live==3) || old[r][c]==0 && live==3 {1} else {0};
        }}
    }
}
