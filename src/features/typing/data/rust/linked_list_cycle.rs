use std::cell::RefCell;
use std::collections::HashSet;
use std::rc::Rc;
impl Solution {
    pub fn has_cycle(head: Option<Rc<RefCell<ListNode>>>) -> bool {
        let mut seen=HashSet::new(); let mut current=head;
        while let Some(node)=current {
            let key=Rc::as_ptr(&node);
            if !seen.insert(key) { return true; }
            current=node.borrow().next.clone();
        }
        false
    }
}
