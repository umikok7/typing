// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn can_jump(nums: Vec<i32>) -> bool {
        let sz = nums.len();
        let mut tmp = 1;

        for i in 0..sz {
            tmp -= 1;
            if tmp < 0 {
                return false;
            }
            // Update `tmp` to be the maximum value between current `tmp` and `nums[i]`.
            tmp = tmp.max(nums[i]);

            // Early exit: if `i + tmp` can reach or exceed the last index, return true.
            if i + tmp as usize >= sz - 1 {
                return true;
            }
        }
        true
    }
}
