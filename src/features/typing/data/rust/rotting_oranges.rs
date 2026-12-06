use std::collections::VecDeque;
impl Solution {
    pub fn oranges_rotting(mut grid: Vec<Vec<i32>>) -> i32 {
        let (m,n)=(grid.len(),grid[0].len()); let mut q=VecDeque::new(); let mut fresh=0;
        for r in 0..m { for c in 0..n { if grid[r][c]==2 { q.push_back((r,c)); } else if grid[r][c]==1 { fresh+=1; } }}
        let mut minutes=0; let dirs=[(1,0),(-1,0),(0,1),(0,-1)];
        while !q.is_empty() && fresh>0 { for _ in 0..q.len() { let (r,c)=q.pop_front().unwrap(); for (dr,dc) in dirs {
            let (y,x)=(r as i32+dr,c as i32+dc); if y>=0&&y<m as i32&&x>=0&&x<n as i32&&grid[y as usize][x as usize]==1 {
                grid[y as usize][x as usize]=2; fresh-=1; q.push_back((y as usize,x as usize));
            }
        }} minutes+=1; }
        if fresh==0 { minutes } else { -1 }
    }
}
