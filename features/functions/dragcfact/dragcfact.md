| Function     | Expected argument | Default keybinding  |
|--------------|-------------------|---------------------|
| dragcfact    | N/A               | `Super+right click` |

The [cfact](Configuration#cfact) value controls the size of tiled windows respective to other
clients within the same area (master, stack, secondary stack area) in many layouts.

The `dragcfact` function allows the `cfact` value of a client to be changed using the mouse,
adjusting the tiled size of the client compared to other clients in the same area.

Note that the `cfact` value does not apply to all layouts.

## Features
* the screen updates as you drag the mouse, what you see is what you get
* the functionality is layout agnostic - mouse movement can be vertical or horizontal
* it is intuitive to use
* mouse cursor changes icon when resizing clients

![dragcfact.gif](https://github.com/bakkeby/patches/wiki/dwm/dragcfact/dragcfact.gif)

There are no external commands for this function.

Back to [Functions](Functions) > [Tiled](Tiled).
