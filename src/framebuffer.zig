const std = @import("std");
const rl = @import("raylib");

pub const Framebuffer = struct {
    width: i32,
    height: i32,
    image: rl.Image,
    texture: ?rl.Texture,
    background_color: rl.Color,

    pub fn init(width: i32, height: i32, color: rl.Color) Framebuffer {
        return Framebuffer{
            .width = width,
            .height = height,
            .image = rl.genImageColor(width, height, color),
            .background_color = color,
            .texture = null,
        };
    }

    pub fn draw_line(self: *Framebuffer, d0: rl.Vector2, d1: rl.Vector2, color: rl.Color) void {
        var x0: i32 = @intFromFloat(d0.x);
        var y0: i32 = @intFromFloat(d0.y);
        const x1: i32 = @intFromFloat(d1.x);
        const y1: i32 = @intFromFloat(d1.y);

        const adx: i32 = if (x1 > x0) x1 - x0 else x0 - x1;
        const ady: i32 = if (y1 > y0) y1 - y0 else y0 - y1;
        const dx = adx;
        const dy = -ady;
        const sx: i32 = if (x0 < x1) 1 else -1;
        const sy: i32 = if (y0 < y1) 1 else -1;
        var err = dx + dy;

        while (true) {
            if (x0 >= 0 and x0 < self.width and y0 >= 0 and y0 < self.height) {
                self.image.drawPixel(x0, y0, color);
            }
            if (x0 == x1 and y0 == y1) break;
            const e2 = 2 * err;
            if (e2 >= dy) {
                err += dy;
                x0 += sx;
            }
            if (e2 <= dx) {
                err += dx;
                y0 += sy;
            }
        }
    }

    pub fn draw_pixel(self: *Framebuffer, x: f32, y: f32, color: rl.Color) !void {
        const i32_x: i32 = @intFromFloat(x);
        const i32_y: i32 = @intFromFloat(y);

        if (i32_x > self.width) return error.BadCoordinates;
        if (i32_y > self.height) return error.BadCoordinates;

        if (i32_x < 0) return error.BadCoordinates;
        if (i32_y < 0) return error.BadCoordinates;

        self.image.drawPixel(i32_x, i32_y, color);
    }

    pub fn clear(self: *Framebuffer) void {
        self.image.clearBackground(self.background_color);
        if (self.texture) |texture| {
            rl.unloadTexture(texture);
        }
    }

    pub fn swap(self: *Framebuffer) !void {
        rl.beginDrawing();
        defer rl.endDrawing();

        self.texture = try rl.loadTextureFromImage(self.image);
        rl.drawTexture(self.texture.?, 0, 0, .white);
    }

    pub fn exportPNG(self: *Framebuffer, path: [:0]const u8) bool {
        return self.image.exportToFile(path);
    }

    pub fn fillPolygon(self: *Framebuffer, vertices: []const rl.Vector2, color: rl.Color) void {
        if (vertices.len < 3) return;

        var ymin: i32 = @intFromFloat(vertices[0].y);
        var ymax: i32 = @intFromFloat(vertices[0].y);
        for (vertices) |v| {
            const vy: i32 = @intFromFloat(v.y);
            if (vy < ymin) ymin = vy;
            if (vy > ymax) ymax = vy;
        }

        if (ymin < 0) ymin = 0;
        if (ymax >= self.height) ymax = self.height - 1;

        var intersections: [256]f32 = undefined;
        var y = ymin;
        while (y <= ymax) : (y += 1) {
            var count: usize = 0;
            const n = vertices.len;
            var i: usize = 0;
            while (i < n) : (i += 1) {
                const j = (i + 1) % n;
                const yi = vertices[i].y;
                const yj = vertices[j].y;

                const yi_i: i32 = @intFromFloat(yi);
                const yj_i: i32 = @intFromFloat(yj);

                if ((yi_i <= y and yj_i > y) or (yj_i <= y and yi_i > y)) {
                    const t = @as(f32, @floatFromInt(y - yi_i)) / @as(f32, @floatFromInt(yj_i - yi_i));
                    const x_intersect = vertices[i].x + t * (vertices[j].x - vertices[i].x);
                    if (count < intersections.len) {
                        intersections[count] = x_intersect;
                        count += 1;
                    }
                }
            }

            std.mem.sort(f32, intersections[0..count], {}, comptime struct {
                fn lessThan(_: void, a: f32, b: f32) bool {
                    return a < b;
                }
            }.lessThan);

            var k: usize = 0;
            while (k + 1 < count) : (k += 2) {
                var x_start: i32 = @intFromFloat(intersections[k]);
                var x_end: i32 = @intFromFloat(intersections[k + 1]);
                if (x_start < 0) x_start = 0;
                if (x_start >= self.width) x_start = self.width - 1;
                if (x_end < 0) x_end = 0;
                if (x_end >= self.width) x_end = self.width - 1;
                var x = x_start;
                while (x <= x_end) : (x += 1) {
                    self.image.drawPixel(x, y, color);
                }
            }
        }
    }

    pub fn drawPolygonOutline(self: *Framebuffer, vertices: []const rl.Vector2, color: rl.Color) void {
        if (vertices.len < 2) return;
        var i: usize = 0;
        while (i < vertices.len) : (i += 1) {
            const j = (i + 1) % vertices.len;
            self.draw_line(vertices[i], vertices[j], color);
        }
    }
};
