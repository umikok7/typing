pub struct MinStack { values: Vec<(i32, i32)> }
impl MinStack {
    pub fn new() -> Self { Self { values: Vec::new() } }
    pub fn push(&mut self, val: i32) {
        let min = self.values.last().map_or(val, |&(_, old)| old.min(val));
        self.values.push((val, min));
    }
    pub fn pop(&mut self) { self.values.pop(); }
    pub fn top(&self) -> i32 { self.values.last().unwrap().0 }
    pub fn get_min(&self) -> i32 { self.values.last().unwrap().1 }
}
