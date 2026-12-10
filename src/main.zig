const std = @import("std");
const routes = @import("api/routes.zig");
const archive = @import("archive/model.zig");
const jobs = @import("workers/job.zig");
const ai = @import("ai/provider.zig");

pub fn main() void {
    std.debug.print(
        \\Zig Document Archive
        \\Backend foundation: Zig 0.17.1
        \\API route contracts: {d}
        \\Archive object types: {d}
        \\Job stages: {d}
        \\AI providers: {d}
        \\
        \\This package contains the backend contracts and frontend.
        \\The production HTTP transport and ONNX Runtime adapter must
        \\be completed and validated against the installed Zig/Android
        \\toolchain before deployment.
        \\
    , .{
        routes.route_count,
        archive.object_type_count,
        jobs.stage_count,
        ai.provider_count,
    });
}
