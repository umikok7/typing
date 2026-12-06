#[derive(Default)]
pub struct Trie { children: [Option<Box<Trie>>; 26], terminal: bool }
impl Trie {
    pub fn new() -> Self { Self::default() }
    pub fn insert(&mut self, word: String) {
        let mut node = self;
        for b in word.bytes() { node = node.children[(b-b'a') as usize].get_or_insert_with(|| Box::new(Trie::default())); }
        node.terminal = true;
    }
    pub fn search(&self, word: String) -> bool { self.find(&word).is_some_and(|n| n.terminal) }
    pub fn starts_with(&self, prefix: String) -> bool { self.find(&prefix).is_some() }
    fn find(&self, word: &str) -> Option<&Trie> {
        let mut node = self;
        for b in word.bytes() { node = node.children[(b-b'a') as usize].as_deref()?; }
        Some(node)
    }
}
