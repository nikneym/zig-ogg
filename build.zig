const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const ogg_dep = b.dependency("ogg", .{});
    const include_path = ogg_dep.path("include");
    const src_path = ogg_dep.path("src");

    const ogg_lib = b.addLibrary(.{
        .name = "ogg",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });

    ogg_lib.addIncludePath(include_path);
    ogg_lib.addIncludePath(src_path);

    ogg_lib.addCSourceFiles(.{
        .root = src_path,
        .files = &.{
            "bitwise.c",
            "framing.c",
        },
    });

    ogg_lib.installHeadersDirectory(include_path, "", .{});
    b.installArtifact(ogg_lib);
}
