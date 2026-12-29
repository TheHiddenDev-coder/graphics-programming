const std = @import("std");
const opengl = @import("zopengl");
const gl = opengl.bindings;

pub const cornflower_blue = rgba(100, 149, 237, 1);
pub const black = rgba(0, 0, 0, 1);
pub const white = rgba(255, 255, 255, 1);

pub fn rgba(r: u8, g: u8, b: u8, a: gl.Float) [4]gl.Float {
    return .{
        @as(gl.Float, @floatFromInt(r)) / 255,
        @as(gl.Float, @floatFromInt(g)) / 255,
        @as(gl.Float, @floatFromInt(b)) / 255,
        a,
    };
}
