// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn climb_stairs(n: i32) -> i32 {
        if n < 2 {
            return n;
        }

        let n = n as usize;
        let mut cache = vec![0; n];

        // Base cases
        cache[0] = 1;
        cache[1] = 2;

        // Fill the cache using dynamic programming
        for i in 2..n {
            cache[i] = cache[i - 1] + cache[i - 2];
        }

        cache[n - 1]
    }
}
