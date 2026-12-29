# Graphics Programming: My first attempt at rendering a vertex

If anybody that does graphics programming for a living, please don't hate me *too* much

## Goal:

By the end of this project I should, theoretically, have a working 2-player game of Atari PONG

## Controls:
ENTER => Start

R => Reset

Up => Right Paddle Up

Down => Right Paddle Down

W => Left Paddle Up

S => Left Paddle Down

## Known problems:

On tiling WMs, the window might get unintentionally resized. If you're using hyprland, add the following to `~/.config/hypr/hyprland.lua`:

```lua
o.window({ title = "^Temu Pong$" }, {
  float = true,
  center = true,
  size = { 800, 600 },
})
```
