const std = @import("std");
const glfw = @import("zglfw");
const opengl = @import("zopengl");

const engine = @import("engine/Engine.zig");

const gl = opengl.bindings;

pub fn main() !void {
    // init glfw
    try glfw.init();
    defer glfw.terminate();

    // create window
    glfw.windowHint(.resizable, false);
    const window = try glfw.Window.create(
        engine.Constants.window_width,
        engine.Constants.window_height,
        "Temu Pong",
        null,
        null,
    );
    defer window.destroy();

    // make window current context
    glfw.makeContextCurrent(window);

    // load opengl:
    try opengl.loadCoreProfile(glfw.getProcAddress, 4, 0);

    while (!window.shouldClose()) {
        glfw.pollEvents();

        const window_size = window.getFramebufferSize();

        std.log.debug("Framebuffer size: {d} {d}", .{
            window_size[0],
            window_size[1],
        });
        gl.clearBufferfv(gl.COLOR, 0, &engine.Colors.black);

        window.swapBuffers();
    }
}
