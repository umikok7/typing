// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
// Definition for a binary tree node.
// pub struct TreeNode {
//   pub val: i32,
//   pub left: Option<Rc<RefCell<TreeNode>>>,
//   pub right: Option<Rc<RefCell<TreeNode>>>,
// }
// 
// impl TreeNode {
//   #[inline]
//   pub fn new(val: i32) -> Self {
//     TreeNode {
//       val,
//       left: None,
//       right: None
//     }
//   }
// }
use std::rc::Rc;
use std::cell::RefCell;
use std::cmp::max;
impl Solution {
    pub fn diameter_of_binary_tree(root: Option<Rc<RefCell<TreeNode>>>) -> i32 {
        let mut diameter = 0;

        fn helper(root: Option<Rc<RefCell<TreeNode>>>, diameter: &mut i32) -> (i32, i32) {
            if let Some(root) = root {
                let (l1, l2) = helper(root.borrow().left.clone(), diameter);
                let (r1, r2) = helper(root.borrow().right.clone(), diameter);

                *diameter = max(*diameter, l1 + l2);
                *diameter = max(*diameter, r1 + r2);

                let l = l1.max(l2) + 1;
                let r = r1.max(r2) + 1;
                return (l, r);
            }

            // (depth, diameter that doesn't pass through )
            (-1, -1)
        }

        let (l, r) = helper(root, &mut diameter);
        diameter = max(diameter, l + r);
        diameter
    }
}
