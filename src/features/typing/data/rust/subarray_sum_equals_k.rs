// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
use std::collections::HashMap;

impl Solution {
    pub fn subarray_sum(nums: Vec<i32>, k: i32) -> i32 {
        let mut temp_sum = 0;
        let mut ret = 0;
        let mut sum_count: HashMap<i32, i32> = HashMap::new();
        sum_count.insert(0, 1);
        
        for &num in nums.iter() {
            temp_sum += num;
            if let Some(&count) = sum_count.get(&(temp_sum - k)) {
                ret += count;
            }
            let entry = sum_count.entry(temp_sum).or_insert(0);
            *entry += 1;
        }
        
        ret
    }
}
