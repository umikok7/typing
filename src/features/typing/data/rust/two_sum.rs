// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
use std::collections::HashMap;

impl Solution {
    pub fn two_sum(numbers: Vec<i32>, target: i32) -> Vec<i32> {
        let mut index_map: HashMap<i32, usize> = HashMap::new();
        
        for (i, &num) in numbers.iter().enumerate() {
            let required_num = target - num;
            if let Some(&index) = index_map.get(&required_num) {
                return vec![index as i32, i as i32];
            }
            index_map.insert(num, i);
        }
        
        vec![-1, -1]
    }
}
