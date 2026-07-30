const std = @import("std");
const rl = @import("raylib");
const fb = @import("framebuffer.zig");

const Vector2 = rl.Vector2;

const poly4 = [_]Vector2{
    .{ .x = 413, .y = 177 }, .{ .x = 448, .y = 159 }, .{ .x = 502, .y = 88 },
    .{ .x = 553, .y = 53 },  .{ .x = 535, .y = 36 },  .{ .x = 676, .y = 37 },
    .{ .x = 660, .y = 52 },  .{ .x = 750, .y = 145 }, .{ .x = 761, .y = 179 },
    .{ .x = 672, .y = 192 }, .{ .x = 659, .y = 214 }, .{ .x = 615, .y = 214 },
    .{ .x = 632, .y = 230 }, .{ .x = 580, .y = 230 }, .{ .x = 597, .y = 215 },
    .{ .x = 552, .y = 214 }, .{ .x = 517, .y = 144 }, .{ .x = 466, .y = 180 },
};

const poly5 = [_]Vector2{
    .{ .x = 682, .y = 175 }, .{ .x = 708, .y = 120 },
    .{ .x = 735, .y = 148 }, .{ .x = 739, .y = 170 },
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

        framebuffer.fillPolygon(&poly4, rl.Color.green);
        framebuffer.fillPolygon(&poly5, rl.Color.black);

        framebuffer.drawPolygonOutline(&poly4, .{ .r = 255, .g = 255, .b = 255, .a = 255 });
        framebuffer.drawPolygonOutline(&poly5, .{ .r = 255, .g = 255, .b = 255, .a = 255 });

        try framebuffer.swap();

        if (!exported) {
            _ = framebuffer.exportPNG("out.png");
            exported = true;
        }
    }
}
