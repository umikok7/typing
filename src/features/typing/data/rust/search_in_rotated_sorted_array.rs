// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn search(nums: Vec<i32>, target: i32) -> i32 {
        let mut lo = 0;
        let mut hi = nums.len() as i32 - 1;

        while lo <= hi {
            let mid = lo + ((hi - lo) >> 1); // Calculate mid index

            if nums[mid as usize] == target {
                return mid; // Target found, return the index
            }

            // If the left half is sorted
            if nums[lo as usize] <= nums[mid as usize] {
                // Check if the target lies within the sorted left half
                if nums[lo as usize] <= target && target <= nums[mid as usize] {
                    hi = mid - 1; // Target is in the left half
                } else {
                    lo = mid + 1; // Move to the right half
                }
            } else {
                // If the right half is sorted
                if nums[mid as usize] <= target && target <= nums[hi as usize] {
                    lo = mid + 1; // Target is in the right half
                } else {
                    hi = mid - 1; // Move to the left half
                }
            }
        }

        -1 // Target not found
    }
}
