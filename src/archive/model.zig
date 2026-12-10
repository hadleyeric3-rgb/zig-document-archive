pub const ObjectType = enum {
    original_input,
    pdf_conversion,
    txt_inference,
    data_analysis,
    structured_json,
};

pub const ObjectStatus = enum { pending, processing, complete, failed };

pub const Relationship = struct {
    from_id: []const u8,
    to_id: []const u8,
    relation: []const u8,
};

pub const ArchiveObject = struct {
    id: []const u8,
    archive_id: []const u8,
    object_type: ObjectType,
    parent_id: ?[]const u8 = null,
    storage_path: []const u8,
    status: ObjectStatus = .pending,
    content_type: []const u8,
    created_at: i64,
};

pub const object_type_count = 5;
