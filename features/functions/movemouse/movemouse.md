One of the basic features in **dwm** is being able to move a floating window using the mouse.

By default the `mousemove` function is bound to `MOD+left click` and hold and drag to move the
window. Note that you do not actually need to keep holding down the modifier key while moving the
window, just holding down the mouse button will do.

If the client is tiled when you start moving the window then it will _snap_ out of it and become
floating after you have moved the mouse cursor 32 pixels (controlled by the `snap` setting in
`config.h`).

![movemouse.gif](features/functions/movemouse/movemouse.gif)

An additional feature is that if the client window border is within `snap` pixels of the window
working area, which is the screen real estate less the space used by the bar(s), then the window
will snap to that edge.

![snap.gif](features/functions/movemouse/snap.gif)

---

In **dusk**/**dawn** the feature is accessible through the `Super+Shift+left click` keybinding.

Optionally the client being moved can have a different transparency level, controlled by the
`moveopacity` setting in `config.h`. This is based on the
[clientopacity](https://dwm.suckless.org/patches/clientopacity/) patch for dwm.

![opacity.gif](features/functions/movemouse/opacity.gif)

There are two additional features that were added:
* [saved](save_floats) float positions are ignored when forcing a tiled window to become floating
by dragging it using the mouse and
* configure requests for the window are ignored for the duration that the window is being moved

The latter is because some applications, [alacritty](https://github.com/alacritty/alacritty) being
one of them, may decide to change the size of the window when it detects that it is being moved to
another monitor. This can cause a jarring effect in multi-monitor setups.

Also see [moveorplace](moveorplace).
