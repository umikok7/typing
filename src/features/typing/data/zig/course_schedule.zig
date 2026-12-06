const std = @import("std");

pub const Solution = struct {
    pub fn canFinish(a: std.mem.Allocator, n: usize, prerequisites: [][2]usize) !bool {
        const graph = try a.alloc(std.ArrayList(usize), n);
        for (graph) |*list| list.* = std.ArrayList(usize).init(a);
        const indegree = try a.alloc(usize, n);
        @memset(indegree, 0);
        for (prerequisites) |p| {
            try graph[p[1]].append(p[0]);
            indegree[p[0]] += 1;
        }
        var q = std.ArrayList(usize).init(a);
        for (indegree, 0..) |v, i| if (v == 0) try q.append(i);
        var seen: usize = 0;
        var i: usize = 0;
        while (i < q.items.len) : (i += 1) {
            seen += 1;
            for (graph[q.items[i]].items) |v| {
                indegree[v] -= 1;
                if (indegree[v] == 0) try q.append(v);
            }
        }
        return seen == n;
    }
};
