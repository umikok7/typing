// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn daily_temperatures(temperatures: Vec<i32>) -> Vec<i32> {
        let mut sol = vec![0; temperatures.len()];
        for i in (0..temperatures.len() - 1).rev() {
            let mut j = i + 1;
            while j < temperatures.len() {
                if temperatures[i] < temperatures[j] {
                    sol[i] = (j - i) as i32;
                    break;
                } else if sol[j] == 0 {
                    break;
                }
                j += sol[j] as usize;
            }
        }
        sol
    }
}
