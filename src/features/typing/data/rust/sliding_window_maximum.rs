use std::collections::VecDeque;
impl Solution {
    pub fn max_sliding_window(nums: Vec<i32>, k: i32) -> Vec<i32> {
        let k = k as usize; let mut deque = VecDeque::new(); let mut answer = Vec::new();
        for i in 0..nums.len() {
            while deque.front().is_some_and(|&j| j + k <= i) { deque.pop_front(); }
            while deque.back().is_some_and(|&j| nums[j] <= nums[i]) { deque.pop_back(); }
            deque.push_back(i);
            if i + 1 >= k { answer.push(nums[*deque.front().unwrap()]); }
        }
        answer
    }
}
