One of the basic features in **dwm** is being able to resize a floating window using the mouse.

By default the `resizemouse` function is bound to `Mod+right click` and hold and drag to resize the
window. Note that you do not actually need to keep holding down the modifier key while resizing the
window, just holding down the mouse button will do.

If the client is tiled when you start resizing the window then it will _snap_ out of it and become
floating after you have moved the mouse cursor 32 pixels (controlled by the `snap` setting in
`config.h`).

![dwm.gif](features/functions/resizemouse/dwm.gif)

The [resizecorners](https://dwm.suckless.org/patches/resizecorners/) patch makes it possible to
resize windows from all corners, not just the bottom right corner.

---

In **dusk**/**dawn** the feature is accessible through the `Super+Shift+right click` keybinding and
the mouse cursor does not warp to any of the corners - you resize from the point where you clicked.

![resizepoint.gif](features/functions/resizemouse/resizepoint.gif)

This is similar to how [spectrwm](https://github.com/conformal/spectrwm) handles mouse resize.

Optionally the client being resized can have a different transparency level, controlled by the
`resizeopacity` setting in `config.h`. This is based on the
[clientopacity](https://dwm.suckless.org/patches/clientopacity/) patch for dwm.

![opacity.gif](features/functions/resizemouse/opacity.gif)

As seen this can give a flickering effect and likely depends on the compositor, but no solution to
this flickering has been found so far.

There are two additional features that were added:
* [saved](save_floats) float positions are ignored when forcing a tiled window to become floating
by resizing it using the mouse and
* configure requests for the window are ignored for the duration that the window is being resized

Also see [resizeorcfacts](resizeorcfacts).

Standalone patch available [here](https://github.com/bakkeby/patches/wiki/resizepoint).
