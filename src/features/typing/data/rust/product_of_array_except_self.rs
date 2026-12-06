// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
impl Solution {
    pub fn product_except_self(nums: Vec<i32>) -> Vec<i32> {
        let mut res = Vec::new();
        let mut prev = nums[0];
        let n = nums.len();
        
        // calc prefix
        res.push(1);
        for i in 1..n{
            let mut prod = 1;
            prod *= prev;
            prev *= nums[i];
            res.push(prod);
        }
        
        // calc suffix
        prev = nums[n - 1];
        for i in (0..n - 1).rev(){
            let mut prod = 1;
            prod *= prev;
            prev *= nums[i];
            res[i] *= prod;
        }

        res
    }
}
