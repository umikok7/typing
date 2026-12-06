// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn max_area(height: Vec<i32>) -> i32 {
        let mut max_area = 0;
        let mut left = 0;
        let mut right = height.len() as i32 - 1;
        while left < right {
            let h_left = height[left as usize];
            let h_right = height[right as usize];

            if h_left < h_right {
                max_area = max_area.max(h_left * (right - left));
                left += 1;
            } else {
                max_area = max_area.max(h_right * (right - left));
                right -= 1;
            }
        }
        max_area
    }
}
