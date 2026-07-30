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

const poly2 = [_]Vector2{
    .{ .x = 321, .y = 335 }, .{ .x = 288, .y = 286 },
    .{ .x = 339, .y = 251 }, .{ .x = 374, .y = 302 },
};

const poly3 = [_]Vector2{
    .{ .x = 377, .y = 249 }, .{ .x = 411, .y = 197 }, .{ .x = 436, .y = 249 },
};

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

        framebuffer.fillPolygon(&poly1, .{ .r = 255, .g = 0, .b = 0, .a = 255 });
        framebuffer.fillPolygon(&poly2, .{ .r = 0, .g = 200, .b = 0, .a = 255 });
        framebuffer.fillPolygon(&poly3, .{ .r = 0, .g = 0, .b = 255, .a = 255 });
        framebuffer.fillPolygon(&poly4, .{ .r = 255, .g = 200, .b = 0, .a = 255 });
        framebuffer.fillPolygon(&poly5, rl.Color.black);

        framebuffer.drawPolygonOutline(&poly1, .{ .r = 255, .g = 255, .b = 255, .a = 255 });
        framebuffer.drawPolygonOutline(&poly2, .{ .r = 255, .g = 255, .b = 255, .a = 255 });
        framebuffer.drawPolygonOutline(&poly3, .{ .r = 255, .g = 255, .b = 255, .a = 255 });
        framebuffer.drawPolygonOutline(&poly4, .{ .r = 255, .g = 255, .b = 255, .a = 255 });
        framebuffer.drawPolygonOutline(&poly5, .{ .r = 255, .g = 255, .b = 255, .a = 255 });

        try framebuffer.swap();

        if (!exported) {
            _ = framebuffer.exportPNG("out.png");
            exported = true;
        }
    }
}
