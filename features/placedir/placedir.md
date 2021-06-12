The [push](https://dwm.suckless.org/patches/push/) patch for dwm allow users to move a window up
and down the stack and this works well with the built-in tile layout.

For grid layouts or the fibonacci spiral / dwindle layouts, as an example, it may be desireable to
move a window in a given direction rather than just up and down the stack. For example to move a
client to take the place of the client on the immediate left of the currently focused client.

This patch allows clients to swap places in a directional manner by calculating the best suitable
candidate based on the position and size of all visible clients.

![placedir.gif](https://github.com/bakkeby/patches/wiki/dwm/placedir/placedir.gif)

## Features
* move a client in any direction (up, down, left, right)
* wraps around within the same monitor (as opposed to moving a window to an adjacent monitor)
* restricted to tiled windows only

This is accessible through `Super+Ctrl+<arrow>` directional keys.

This can be triggered externally using the dusk client (`duskc`).

```sh
duskc run_command placedir 0  # Left
duskc run_command placedir 1  # Right
duskc run_command placedir 2  # Up
duskc run_command placedir 3  # Down
```

Full details and standalone patch can be found
[here](https://github.com/bakkeby/patches/wiki/placedir).

Also see [focusdir](focusdir).