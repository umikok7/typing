use std::cell::RefCell;
use std::collections::HashSet;
use std::rc::Rc;
impl Solution {
    pub fn detect_cycle(head: Option<Rc<RefCell<ListNode>>>) -> Option<Rc<RefCell<ListNode>>> {
        let mut seen=HashSet::new(); let mut current=head;
        while let Some(node)=current.clone() {
            if !seen.insert(Rc::as_ptr(&node)) { return Some(node); }
            current=node.borrow().next.clone();
        }
        None
    }
}
