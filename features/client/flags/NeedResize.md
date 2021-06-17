If a window is not visible when a configure request to resize or move the window is received then
the window will not change size or position.

`NeedResize` is an internal flag that is set in the above situation and has the effect that the
change in size or position is applied when the window is made visible (e.g. when the workspace the
window belongs to is shown).

The idea stems from the [autoresize](https://dwm.suckless.org/patches/autoresize/) patch for dwm.

The flag is also set automatically when the [placemouse](placemouse) feature is used (see
[MovePlace](MovePlace)).

Setting this flag via client [rules](Client_Rules) serves no purpose.

Back to [Features](Features) > [Flags](Flags).
