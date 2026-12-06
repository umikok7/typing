use std::cell::RefCell;
use std::collections::HashMap;
use std::rc::Rc;

impl Solution {
    pub fn copy_random_list(head: Option<Rc<RefCell<Node>>>) -> Option<Rc<RefCell<Node>>> {
        let mut copies: HashMap<*const RefCell<Node>, Rc<RefCell<Node>>> = HashMap::new();
        let mut pending = Vec::new();
        if let Some(node) = head.clone() { pending.push(node); }
        while let Some(node) = pending.pop() {
            let key = Rc::as_ptr(&node);
            if copies.contains_key(&key) { continue; }
            let (val, next, random) = { let n = node.borrow(); (n.val, n.next.clone(), n.random.clone()) };
            copies.insert(key, Rc::new(RefCell::new(Node::new(val))));
            if let Some(n) = next { pending.push(n); }
            if let Some(n) = random { pending.push(n); }
        }
        for (key, copy) in &copies {
            let original = unsafe { &**key }.borrow();
            let next = original.next.as_ref().map(|n| copies[&Rc::as_ptr(n)].clone());
            let random = original.random.as_ref().map(|n| copies[&Rc::as_ptr(n)].clone());
            copy.borrow_mut().next = next;
            copy.borrow_mut().random = random;
        }
        head.map(|node| copies[&Rc::as_ptr(&node)].clone())
    }
}
