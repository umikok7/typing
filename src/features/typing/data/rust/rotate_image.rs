// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn rotate(matrix: &mut Vec<Vec<i32>>) {
        let n = matrix.len();
        for i in 0..n / 2 {
            for j in i..n - i - 1 {
                let pos = [
                    (i, j),
                    (j, n - 1 - i),
                    (n - 1 - i, n - 1 - j),
                    (n - 1 - j, i),
                ];

                let mut t = matrix[pos[0].0][pos[0].1];
                for k in 1..pos.len() {
                    let temp = matrix[pos[k].0][pos[k].1];
                    matrix[pos[k].0][pos[k].1] = t;
                    t = temp;
                }
                matrix[pos[0].0][pos[0].1] = t;
            }
        }
    }
}
