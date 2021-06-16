`Floating` is a flag that indicates that the client window is floating, as in not tiled by the
window manager.

A client window can switch between floating and tiled mode via the [togglefloating](togglefloating)
function unless the window is also [fixed](Fixed) (i.e. not resizeable). Optionally the floating
size and position of the client can be [saved](save_floats).

A floating window can be [moved](movemouse) or [resized](resizemouse) using the mouse.

Floating windows can overlap. The `MOD+left mouse click` keybinding will bring a floating window on
top.

A floating window will always stay on top of tiled windows unless the [FocusedOnTop](FocusedOnTop)
functionality is enabled, which allows for a tiled window to display on top of a floating window as
long as it has focus.

The `Floating` flag is commonly used in client [rules](Client_Rules) to make a client window start
as floating.

The size and position of a window that starts out as floating depends on the size hints provided by
the application. If there are no size hints or the size hints are outside of the window drawing area
then the window will be placed in the top left corner of the window drawing area.

The position of a floating window can be overridden by either the [Centered](Centered) flag, which
positions the floating window in the center of the window drawing area, or by the
[floatpos](floatpos) client rule option allowing more fine-grained control over the size and
position of the window.

The window titles for floating clients are by default show separately in a secondary bar at the
bottom of the screen. If you prefer to show hidden windows in the main bar along other windows then
you can set the weight of floating windows to `1`.

```c
static int flexwintitle_floatweight      = 0;  // floating window title weight, set to 0 to not show floating windows
```

See [flexwintitle](flexwintitle) for more details.

-----

Floating windows will get the \_IS\_FLOATING window property set to 1 which a compositor can take
advantage of.

Here is an example configuration for picom which lets you have shadows for floating windows, but
no shadow for tiled windows.

```c
shadow-exclude = [
  "_IS_FLOATING@:32c = 0"
];
```

In practice the above is saying to exclude shadows where the \_IS\_FLOATING property is explicitly
set to 0. One could also use `"! _IS_FLOATING@:32c = 1"`, but the side effect of this is that it
will remove shadows from context menus as well.

-----

Back to [Features](Features) > [Flags](Flags).