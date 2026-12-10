const provider = @import("provider.zig");

pub const Registry = struct {
    local_onnx: ?provider.Provider = null,
    remote_api: ?provider.Provider = null,

    pub fn select(self: *const Registry, preferred: provider.ProviderKind) ?provider.Provider {
        return switch (preferred) {
            .local_onnx => self.local_onnx orelse self.remote_api,
            .remote_api => self.remote_api orelse self.local_onnx,
        };
    }
};
