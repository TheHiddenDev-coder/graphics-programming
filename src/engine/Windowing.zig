const std = @import("std");
const glfw = @import("zglfw");

pub const window_height = 600;
pub const window_width = 800;

window: *glfw.Window,
