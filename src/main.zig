const std = @import("std");
const rl = @import("raylib");
const fb = @import("framebuffer.zig");

const Vector2 = rl.Vector2;

const poly3 = [_]Vector2{
    .{ .x = 377, .y = 249 }, .{ .x = 411, .y = 197 }, .{ .x = 436, .y = 249 },
};

pub fn main(_: std.process.Init) !void {
    const width = 800;
    const height = 600;
    var framebuffer = fb.Framebuffer.init(width, height, rl.Color.black);

    rl.initWindow(width, height, "Poligonos");
    defer rl.closeWindow();
    rl.setTargetFPS(60);

    var exported = false;

    while (!rl.windowShouldClose()) {
        framebuffer.clear();

        framebuffer.fillPolygon(&poly3, rl.Color.red);
        framebuffer.drawPolygonOutline(&poly3, .{ .r = 255, .g = 255, .b = 255, .a = 255 });

        try framebuffer.swap();

        if (!exported) {
            _ = framebuffer.exportPNG("out.png");
            exported = true;
        }
    }
}
