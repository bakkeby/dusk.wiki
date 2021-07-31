There is a relatively simple [save floats](https://dwm.suckless.org/patches/save_floats/) patch for
**dwm** which hooks into the [togglefloating](togglefloating) function to save and restore
the size and position of a client window when switching between tiled and floating mode.

If you have a floating window and you trigger the `togglefloating` function then the floating size
and position of the client is recorded before the client goes back to being tiled.

When you then trigger `togglefloating` again the client becomes floating again and the previous size
and position is restored.

One minor issue with the patch is that if the client is tiled when using the mouse to move or resize
a client window then this will trigger a call to `togglefloating` once the cursor has moved more
than 32 pixels (controlled by the `snap` setting in [config.h](Configuration#snap)). When this
happens the window will flicker briefly as the saved size and location is restored before the window
is resized again according to the mouse cursor position.

It is also worth noting that saved float positions are not restored when moving from a tiled layout
to a floating layout.

---

In **dusk**/**dawn** the saving of float positions are taken a step further.

The floating size and position are stored automatically when:
* when the client window is moved using the mouse ([movemouse](movemouse))
* when the client window is resized using the mouse ([resizemouse](resizemouse))
* the client is moved from one monitor to another
* when the client window is maximized horizontally, vertically, or both

The floating size and position are restored automatically:
* whenever a tiled client becomes floating and
* when the layout changes from tiled to floating

Additional features:
* float size and positions are recorded on a per monitor basis
* float size and positions are remembered across restarts
* float size and positions are _relative to the workspace window area_

As for the latter it means that in **dawn** the saved float positions are the exact locations on the
monitor (as you'd expect) whereas in **dusk** the saved float positions are relative to the space
available to the workspace. The difference is only noticeable when you view two workspaces at once
and all the floating windows are positioned within their respective workspace.

![save_floats.gif](features/topics/save_floats/save_floats.gif)
