use std::cell::RefCell;
use std::rc::Rc;
use std::collections::VecDeque;

impl Solution {
    pub fn right_side_view(root: Option<Rc<RefCell<TreeNode>>>) -> Vec<i32> {
        let mut answer = Vec::new(); let mut queue = VecDeque::new();
        if let Some(root) = root { queue.push_back(root); }
        while !queue.is_empty() {
            let width = queue.len();
            for i in 0..width {
                let node = queue.pop_front().unwrap(); let n = node.borrow();
                if i == width - 1 { answer.push(n.val); }
                if let Some(left) = n.left.clone() { queue.push_back(left); }
                if let Some(right) = n.right.clone() { queue.push_back(right); }
            }
        }
        answer
    }
}
