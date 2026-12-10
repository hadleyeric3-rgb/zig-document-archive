pub const ProviderKind = enum { onnx_local, remote_api };

pub const ProviderConfig = struct {
    kind: ProviderKind,
    endpoint: ?[]const u8 = null,
    model: []const u8,
    timeout_ms: u32 = 120_000,
};

pub const OcrPage = struct {
    page_number: u32,
    text: []const u8,
    confidence: ?f32 = null,
};

pub const provider_count = 2;

// Provider contract: concrete ONNX Runtime and remote HTTP adapters implement
// page-level OCR and text-analysis operations. The Zig archive layer stores
// results and provenance; it does not embed model weights.
