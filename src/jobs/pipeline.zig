const models = @import("../models.zig");

pub const Pipeline = struct {
    /// A stage is complete only when its output object has been persisted and
    /// linked to its input. Failed stages can be retried independently.
    pub fn nextStage(stage: models.JobStage) ?models.JobStage {
        return switch (stage) {
            .conversion => .text_inference,
            .text_inference => .analysis,
            .analysis => .json_validation,
            .json_validation => .indexing,
            .indexing => null,
        };
    }
};
