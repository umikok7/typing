// Adapted from LeetCode-in-Rust, MIT licensed; see LICENSE-MIT and NOTICE.md.
// Definition for singly-linked list.
// pub struct ListNode {
//   pub val: i32,
//   pub next: Option<Box<ListNode>>
// }
// 
// impl ListNode {
//   #[inline]
//   fn new(val: i32) -> Self {
//     ListNode {
//       next: None,
//       val
//     }
//   }
// }
impl Solution {
    pub fn remove_nth_from_end(head: Option<Box<ListNode>>, n: i32) -> Option<Box<ListNode>> {
        // Use a naive solution
        // Get the length of the list
        // Traverse again up to target - 1, remove target and point next to the next item
        let mut length: i32 = 0;
        let mut node: &Option<Box<ListNode>> = &head;
        while let Some(node_val) = node {
            length += 1;
            node = &node_val.next;
        }

        // Create a new list to contain the result with node removed from it
        let mut result = Some(Box::new(ListNode::new(0)));
        let mut current = result.as_mut();
        let mut node = &head;
        let mut x: i32 = 1;

        while let Some(node_val) = node {
            if (length - x + 1) != n {
                current.as_mut().unwrap().next = Some(Box::new(ListNode::new(node_val.val)));
                current = current.unwrap().next.as_mut();
            }
            x += 1;
            node = &node_val.next;
        }

        result.unwrap().next
    }
}
