// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn max_sub_array(nums: Vec<i32>) -> i32 {
        let mut maxi = i32::MIN;
        let mut sum = 0;
        for &num in nums.iter() {
            // calculating sub-array sum
            sum += num;
            maxi = maxi.max(sum);
            // if the sum is negative, reset it to 0
            if sum < 0 {
                sum = 0;
            }
        }
        maxi
    }
}
