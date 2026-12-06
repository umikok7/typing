// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn search_range(nums: Vec<i32>, target: i32) -> Vec<i32> {
        let mut ans = vec![-1, -1];
        ans[0] = Solution::helper(&nums, target, false);
        ans[1] = Solution::helper(&nums, target, true);
        ans
    }

    fn helper(nums: &[i32], target: i32, equals: bool) -> i32 {
        let (mut l, mut r) = (0, nums.len() as i32 - 1);
        let mut result = -1;
        while l <= r {
            let mid = l + (r - l) / 2;
            if nums[mid as usize] == target {
                result = mid;
            }
            if nums[mid as usize] < target || (nums[mid as usize] == target && equals) {
                l = mid + 1;
            } else {
                r = mid - 1;
            }
        }
        result
    }
}
