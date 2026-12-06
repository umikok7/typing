// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn num_islands(grid: Vec<Vec<char>>) -> i32 {
        let mut num_of_islands: i32 = 0;
        let mut current_index: i32 = 1;
        let height = grid.len();
        let width = grid[0].len();
        let mut part_of_island = vec![0; width * height];
        let mut pos;

        for current in 0..height * width {
            let x = current / width;
            let y = current % width;

            if grid[x][y] == '1' {
                let left = if y > 0 {
                    part_of_island[current - 1]
                } else {
                    0
                };

                let up = if x > 0 {
                    part_of_island[current - width]
                } else {
                    0
                };

                if up > 1 {
                    if left > 1 && left != up {
                        for i in 0..width {
                            pos = part_of_island[current - i];
                            if pos == left {
                                part_of_island[current - i] = up;
                            }
                        }
                        num_of_islands -= 1;
                    }
                    part_of_island[current] = up;
                    continue;
                } else if left > 1 {
                    part_of_island[current] = left;
                    continue;
                }

                current_index += 1;
                num_of_islands += 1;
                part_of_island[current] = current_index;
            }
        }

        num_of_islands
    }
}
