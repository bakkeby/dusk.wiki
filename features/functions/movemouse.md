| Function      | Expected argument            | Default keybinding         |
|---------------|------------------------------|----------------------------|
| movemouse     | N/A (or 11)                  | `Super+Shift+left click`   |

One of the basic features is being able to move a floating window using the mouse.

If the window is [floating](Floating) then `Super+left click` and hold and drag can be used to move
the window around. This is using the [[moveorplace]] proxy function.

If the window is [tiled](Tiled) then `Super+Shift+left click` and hold and drag to make the window
_snap_ out and become floating once the mouse cursor has moved 32 pixels. This is controlled by the
`snap` setting in [config.h](Configuration#snap).

Note that you do not actually need to keep holding down the modifier key while moving the
window, just holding down the mouse button will do.

![movemouse.gif](features/functions/movemouse.gif)

An additional feature is that if the client window border is within `snap` pixels of the monitor
window area, which is the screen real estate less the space used by the bar(s), then the window
will snap to that edge.

![snap.gif](features/functions/movemouse_snap.gif)

If the [[SnapToWindows]] functionality is enabled then the client window border will
snap to other floating client windows as well.

If the [[SnapToGaps]] functionality is enabled then the client window border will snap to the
outer gaps of the workspace.

Optionally the client being moved can have a different transparency level, controlled by the
`moveopacity` setting in [config.h](Configuration#moveopacity).

![opacity.gif](features/functions/movemouse_opacity.gif)

[Saved](Save_Floats) float positions are ignored when forcing a tiled window to become
floating by dragging it using the mouse.

If the [[AllowNoModifierButtons]] functionality is enabled then windows can
also be moved using the mouse only if:
   - the mouse has the back button (Button8) and
   - the client does not have the [[OnlyModButtons]] flag set

There are no external commands for this function.

Also see [[moveorplace]].

Back to [[Functions]] > [[Floating]].
