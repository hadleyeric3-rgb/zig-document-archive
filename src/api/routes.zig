pub const Method = enum { get, post, delete };
pub const Route = struct { method: Method, path: []const u8, purpose: []const u8 };

pub const route_count = 13;
pub const routes = [_]Route{
    .{ .method = .get, .path = "/api/archives", .purpose = "List archives" },
    .{ .method = .post, .path = "/api/archives", .purpose = "Create archive" },
    .{ .method = .get, .path = "/api/archives/:id", .purpose = "Get archive" },
    .{ .method = .delete, .path = "/api/archives/:id", .purpose = "Delete archive" },
    .{ .method = .post, .path = "/api/archives/:id/upload", .purpose = "Upload source files" },
    .{ .method = .post, .path = "/api/archives/:id/process", .purpose = "Start processing pipeline" },
    .{ .method = .get, .path = "/api/archives/:id/objects", .purpose = "List related objects" },
    .{ .method = .get, .path = "/api/objects/:id", .purpose = "Get object metadata" },
    .{ .method = .delete, .path = "/api/objects/:id", .purpose = "Delete object" },
    .{ .method = .get, .path = "/api/objects/:id/text", .purpose = "Get OCR text" },
    .{ .method = .get, .path = "/api/objects/:id/json", .purpose = "Get structured JSON" },
    .{ .method = .get, .path = "/api/objects/:id/status", .purpose = "Get processing status" },
    .{ .method = .get, .path = "/api/jobs/:id", .purpose = "Get job status" },
};
