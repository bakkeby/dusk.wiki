The built-in `zoom` function in dwm works by rotating the stack such that the currently selected
client becomes the master client.

This has the side effect of all client windows changing position.

In dusk / dawn the [zoomswap](https://dwm.suckless.org/patches/zoomswap/) patch for dwm has been
applied which swaps the position of the currently selected client and the master client in the
stack which means that the position of all other visible clients remain intact.

![zoom.gif](features/functionality/zoom/zoom.gif)


## Features
* the currently selected client swaps places with the master client
* if the currently selected client is the master client, then this is swapped with the client that
  was the last one to be swapped (on the current workspace)

This feature is available through `Super+middle click` using the mouse on either the window title
or on the window itself, or via the default keybinding of `Super+Alt+m`

This can be also triggered externally using the dusk client (`duskc`).

```sh
duskc run_command zoom
```

Standalone patch can be found
[here](https://dwm.suckless.org/patches/zoomswap/).
