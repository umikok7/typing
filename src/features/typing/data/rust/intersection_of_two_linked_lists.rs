impl Solution {
    pub fn get_intersection_node(head_a: Option<Rc<RefCell<ListNode>>>, head_b: Option<Rc<RefCell<ListNode>>>) -> Option<Rc<RefCell<ListNode>>> {
        let mut a = head_a.clone(); let mut b = head_b.clone();
        let mut switched_a = false; let mut switched_b = false;
        while match (&a, &b) { (Some(x), Some(y)) => !Rc::ptr_eq(x,y), (None,None) => false, _ => true } {
            if let Some(node) = a.clone() { a = node.borrow().next.clone(); }
            else if !switched_a { a = head_b.clone(); switched_a = true; } else { break; }
            if let Some(node) = b.clone() { b = node.borrow().next.clone(); }
            else if !switched_b { b = head_a.clone(); switched_b = true; } else { break; }
        }
        match (a,b) { (Some(x), Some(y)) if Rc::ptr_eq(&x,&y) => Some(x), _ => None }
    }
}
