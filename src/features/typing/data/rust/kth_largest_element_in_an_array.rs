// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn find_kth_largest(nums: Vec<i32>, mut k: i32) -> i32 {
        const NEGATIVE_OFFSET: usize = 10_000;

        let mut freq_array = [0; 20_001];
        for n in nums {
            freq_array[n as usize + NEGATIVE_OFFSET] += 1;
        }

        for i in (0..freq_array.len()).rev() {
            k -= freq_array[i];
            if k <= 0 {
                return (i - NEGATIVE_OFFSET) as i32;
            }
        }

        0
    }
}
