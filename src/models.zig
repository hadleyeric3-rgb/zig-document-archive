pub const ObjectType = enum {
    original_input,
    pdf_conversion,
    txt_inference,
    data_analysis,
    structured_json,
};

pub const ObjectStatus = enum {
    queued,
    processing,
    complete,
    failed,
};

pub const JobStage = enum {
    conversion,
    text_inference,
    analysis,
    json_validation,
    indexing,
};

pub const RelationshipType = enum {
    converted_from,
    inferred_from,
    analyzed_from,
    structured_from,
    derived_from,
};

pub const Relationship = struct {
    from_object_id: []const u8,
    to_object_id: []const u8,
    relationship_type: RelationshipType,
};

pub const Archive = struct {
    id: []const u8,
    title: []const u8,
    created_at: []const u8,
    object_ids: []const []const u8,
};

pub const ArchiveObject = struct {
    id: []const u8,
    archive_id: []const u8,
    object_type: ObjectType,
    parent_id: ?[]const u8 = null,
    storage_path: []const u8,
    mime_type: []const u8,
    status: ObjectStatus = .queued,
    checksum_sha256: ?[]const u8 = null,
    created_at: []const u8,
    metadata_json: []const u8 = "{}",
};

pub const ProcessingJob = struct {
    id: []const u8,
    archive_id: []const u8,
    input_object_id: []const u8,
    output_object_id: ?[]const u8 = null,
    stage: JobStage,
    status: ObjectStatus = .queued,
    provider_id: ?[]const u8 = null,
    model_id: ?[]const u8 = null,
    attempt: u32 = 0,
    error_message: ?[]const u8 = null,
    created_at: []const u8,
    updated_at: []const u8,
};
