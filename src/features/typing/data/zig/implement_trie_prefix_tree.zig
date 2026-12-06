const std = @import("std");

pub const Solution = struct {
    pub const Trie = struct {
        children: [26]?*Trie = .{null} ** 26,
        terminal: bool = false,
        allocator: std.mem.Allocator,

        pub fn init(allocator: std.mem.Allocator) Trie {
            return .{ .allocator = allocator };
        }

        pub fn insert(self: *Trie, word: []const u8) !void {
            var node = self;
            for (word) |char| {
                const index: usize = char - 'a';
                if (node.children[index] == null) {
                    node.children[index] = try self.allocator.create(Trie);
                    node.children[index].?.* = Trie.init(self.allocator);
                }
                node = node.children[index].?;
            }
            node.terminal = true;
        }

        pub fn search(self: *Trie, word: []const u8) bool {
            const node = self.find(word) orelse return false;
            return node.terminal;
        }

        pub fn startsWith(self: *Trie, word: []const u8) bool {
            return self.find(word) != null;
        }

        fn find(self: *Trie, word: []const u8) ?*Trie {
            var node = self;
            for (word) |char| {
                node = node.children[char - 'a'] orelse return null;
            }
            return node;
        }
    };
};
