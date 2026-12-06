const std = @import("std");

pub const Solution = struct {
    pub const TreeNode = struct { val: i32, left: ?*TreeNode = null, right: ?*TreeNode = null };
    pub fn isValidBST(root: ?*TreeNode) bool {
        return valid(root, null, null);
    }
    fn valid(n: ?*TreeNode, lo: ?i64, hi: ?i64) bool {
        if (n) |p| {
            const v: @TypeOf(@as(i64, 0)) = p.val;
            if ((lo != null and v <= lo.?) or (hi != null and v >= hi.?)) return false;
            return valid(p.left, lo, v) and valid(p.right, v, hi);
        }
        return true;
    }
};
