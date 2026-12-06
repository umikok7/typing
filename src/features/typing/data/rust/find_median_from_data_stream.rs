use std::collections::BinaryHeap;
use std::cmp::Reverse;
pub struct MedianFinder { lower: BinaryHeap<i32>, upper: BinaryHeap<Reverse<i32>> }
impl MedianFinder {
    pub fn new() -> Self { Self { lower: BinaryHeap::new(), upper: BinaryHeap::new() } }
    pub fn add_num(&mut self, num: i32) {
        self.lower.push(num); self.upper.push(Reverse(self.lower.pop().unwrap()));
        if self.upper.len() > self.lower.len() { self.lower.push(self.upper.pop().unwrap().0); }
    }
    pub fn find_median(&self) -> f64 {
        if self.lower.len() == self.upper.len() { (*self.lower.peek().unwrap() as f64 + self.upper.peek().unwrap().0 as f64)/2.0 }
        else { *self.lower.peek().unwrap() as f64 }
    }
}
