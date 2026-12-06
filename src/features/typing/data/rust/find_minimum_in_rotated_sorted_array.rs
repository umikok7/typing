// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn find_min(nums: Vec<i32>) -> i32 {
        let mut left:isize = 0;
        let mut right:isize = nums.len() as isize - 1;

        while left + 1 < right {
            let mid = left + (right - left) / 2;
            if nums[mid as usize] < nums[right as usize] {
                right = mid;
            } else {
                left = mid;
            }
        }

        if nums[left as usize] < nums[right as usize] {
            nums[left as usize]
        } else {
            nums[right as usize]
        }
    }
}
