pub const Stage = enum {
    ingest,
    pdf_conversion,
    text_inference,
    data_analysis,
    json_validation,
    indexing,
};

pub const JobStatus = enum { queued, running, succeeded, failed, cancelled };

pub const Job = struct {
    id: []const u8,
    archive_id: []const u8,
    source_object_id: []const u8,
    stage: Stage,
    status: JobStatus = .queued,
    attempts: u32 = 0,
    error_message: ?[]const u8 = null,
};

pub const stage_count = 6;
