// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn jump(nums: Vec<i32>) -> i32 {
        let mut length = 0;
        let mut max_length = 0;
        let mut min_jump = 0;

        for i in 0..(nums.len() - 1) {
            length -= 1;
            max_length -= 1;
            max_length = max_length.max(nums[i]);

            if length <= 0 {
                length = max_length;
                min_jump += 1;
            }

            if length >= (nums.len() - i - 1) as i32 {
                return min_jump;
            }
        }

        min_jump
    }
}
