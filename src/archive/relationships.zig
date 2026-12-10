const models = @import("../models.zig");

pub const Graph = struct {
    relationships: []const models.Relationship = &.{},

    pub fn outgoing(self: Graph, object_id: []const u8) []const models.Relationship {
        var count: usize = 0;
        for (self.relationships) |r| {
            if (std.mem.eql(u8, r.from_object_id, object_id)) count += 1;
        }
        _ = count;
        return self.relationships;
    }
};

const std = @import("std");
