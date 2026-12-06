use std::collections::{HashMap, VecDeque};

pub struct LRUCache { capacity: usize, values: HashMap<i32, i32>, order: VecDeque<i32> }
impl LRUCache {
    pub fn new(capacity: i32) -> Self { Self { capacity: capacity as usize, values: HashMap::new(), order: VecDeque::new() } }
    pub fn get(&mut self, key: i32) -> i32 {
        if let Some(&value) = self.values.get(&key) {
            self.order.retain(|&k| k != key); self.order.push_back(key); value
        } else { -1 }
    }
    pub fn put(&mut self, key: i32, value: i32) {
        if self.values.contains_key(&key) { self.order.retain(|&k| k != key); }
        else if self.values.len() == self.capacity {
            if let Some(old) = self.order.pop_front() { self.values.remove(&old); }
        }
        if self.capacity > 0 { self.values.insert(key, value); self.order.push_back(key); }
    }
}
