// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn rob(nums: Vec<i32>) -> i32 {
        if nums.is_empty() {
            return 0;
        }
        if nums.len() == 1 {
            return nums[0];
        }
        if nums.len() == 2 {
            return std::cmp::max(nums[0], nums[1]);
        }

        let mut profit = vec![0; nums.len()];
        profit[0] = nums[0];
        profit[1] = std::cmp::max(nums[0], nums[1]);

        for i in 2..nums.len() {
            profit[i] = std::cmp::max(profit[i - 1], nums[i] + profit[i - 2]);
        }

        profit[nums.len() - 1]
    }
}
