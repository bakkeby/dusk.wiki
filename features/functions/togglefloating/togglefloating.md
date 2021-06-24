`togglefloating` is a function that switches between tiled and floating mode for a client:
* if a client is tiled when this function is called then it will become floating and the remaining
tiled clients will be arranged to cover the available gap that the now floating client left behind
* if a client is floating when this function is called then it will become tiled and all tiled
clients will be arranged to give room for the new tiled client

The tiled position of the client, respective to other tiled clients, remains intact when moving a
client in and out of floating mode.

The default keybinding to trigger this feature is `Super+g`.

---

In **dwm** this function has the default keybinding of `MOD+Shift+space` and does no more than as
described above.

When moving a client from tiling to floating mode then the window position will remain precisely
where it was when tiled while the size of the client will depend on the size hints of the window.

---

In **dusk**/**dawn** when moving from tiling to floating mode the size and position depends on two
things:
* if a [saved](save_floats/) size and position exists for the client then those will be
restored
* otherwise the window will be centered and take up 80% of the screen

![togglefloating.gif](features/functions/togglefloating/togglefloating.gif)

The latter makes for a "semi-fullscreen" feature which can be handy depending on the workflow. This
is controlled by the `toggle_float_pos` setting in `config.h`. Refer to
[floatpos](https://github.com/bakkeby/patches/wiki/floatpos) for further details on configuration
options should you need it. This feature can also be explicitly triggered with the keybinding of
`Super+Ctrl+g`.