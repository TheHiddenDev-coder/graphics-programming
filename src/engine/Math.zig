const std = @import("std");
const glfw = @import("zglfw");
const opengl = @import("zopengl");

const gl = opengl.bindings;

const Vec2i = struct {
    x: gl.Int,
    y: gl.Int,

    pub fn init(x: gl.Int, y: gl.Int) @This() {
        return @This(){ .x = x, .y = y };
    }
};
