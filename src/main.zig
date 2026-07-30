const std = @import("std");
const rl = @import("raylib");
const fb = @import("framebuffer.zig");

const Vector2 = rl.Vector2;

const poly2 = [_]Vector2{
    .{ .x = 321, .y = 335 }, .{ .x = 288, .y = 286 },
    .{ .x = 339, .y = 251 }, .{ .x = 374, .y = 302 },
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

        framebuffer.fillPolygon(&poly2, rl.Color.blue);
        framebuffer.drawPolygonOutline(&poly2, .{ .r = 255, .g = 255, .b = 255, .a = 255 });

        try framebuffer.swap();

        if (!exported) {
            _ = framebuffer.exportPNG("out.png");
            exported = true;
        }
    }
}
