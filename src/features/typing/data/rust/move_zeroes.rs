// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn move_zeroes(nums: &mut Vec<i32>) {
        let mut first_zero = 0;
        for i in 0..nums.len() {
            if nums[i] != 0 {
                Solution::swap(first_zero, i, nums);
                first_zero += 1;
            }
        }
    }

    fn swap(index1: usize, index2: usize, nums: &mut Vec<i32>) {
        nums.swap(index1, index2);
    }
}
