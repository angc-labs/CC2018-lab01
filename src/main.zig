const std = @import("std");
const rl = @import("raylib");
const fb = @import("framebuffer.zig");

const Vector2 = rl.Vector2;

const poly1 = [_]Vector2{
    .{ .x = 165, .y = 380 }, .{ .x = 185, .y = 360 }, .{ .x = 180, .y = 330 },
    .{ .x = 207, .y = 345 }, .{ .x = 233, .y = 330 }, .{ .x = 230, .y = 360 },
    .{ .x = 250, .y = 380 }, .{ .x = 220, .y = 385 }, .{ .x = 205, .y = 410 },
    .{ .x = 193, .y = 383 },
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

        framebuffer.fillPolygon(&poly1, rl.Color.yellow);
        framebuffer.drawPolygonOutline(&poly1, .{ .r = 255, .g = 255, .b = 255, .a = 255 });

        try framebuffer.swap();

        if (!exported) {
            _ = framebuffer.exportPNG("out.png");
            exported = true;
        }
    }
}
