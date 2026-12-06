impl Solution {
    pub fn num_squares(n: i32) -> i32 {
        let n = n as usize; let mut dp = vec![i32::MAX; n+1]; dp[0] = 0;
        for value in 1..=n { let mut square = 1; while square*square <= value { dp[value] = dp[value].min(dp[value-square*square]+1); square += 1; } }
        dp[n]
    }
}
