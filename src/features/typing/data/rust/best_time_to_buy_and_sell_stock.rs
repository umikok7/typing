// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn max_profit(prices: Vec<i32>) -> i32 {
        let mut max_profit = 0;
        let mut min_price = prices[0];

        for price in prices.iter().skip(1) {
            if *price > min_price {
                max_profit = max_profit.max(*price - min_price);
            } else {
                min_price = *price;
            }
        }

        max_profit
    }
}
