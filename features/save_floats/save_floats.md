There is a relatively simple [save floats](https://dwm.suckless.org/patches/save_floats/) patch for
**dwm** which hooks into the [togglefloating](features/togglefloating) function to save and restore
the size and position of a client window when switching between tiled and floating mode.

---

In **dwm** the patch does as described above. If you have a floating window and you trigger the
`togglefloating` function then the floating size and position of the client is recorded before the
client goes back to being tiled.

When you then trigger `togglefloating` again the client becomes floating again and the previous size
and position is restored.

One minor issue with the patch is that if the client is tiled when using the mouse to move or resize
a client window then this will trigger a call to `togglefloating` once the cursor has moved more
than 32 pixels (controlled by the `snap` setting in `config.h`). When this happens the window will
flicker briefly as the saved size and location is restored before the window is resized again
according to the mouse cursor position.

---

In **dusk**/**dawn** there are two ways the floating size and position of a client window can be
recorded:
* the size and position can be saved automatically whenever you use the mouse to resize or move a
client window or
* the size and position must be explicitly saved by the end user should they need it

Which of the two is used depends on the `AutoSaveFloats` setting and can be enabled through the
`functionality` setting in `config.h`.

Saved float positions only apply when `togglefloating` is used manually and do not affect moving or
resizing client windows using the mouse.

The size and position of floating clients can be saved manually with the keyboard shortcut
`Super+Shift+g`.

![save_floats.gif](features/save_floats/save_floats.gif)
