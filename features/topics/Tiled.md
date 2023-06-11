A tiled window is a window that is automatically sized and positioned by the window manager.

Windows are typically arranged as non-overlapping tiles that collectively cover the entire
workspace area, hence the term "tiling window manager" was coined.

This is the opposite of [floating](Floating) windows which are freely placed and sized by the user.

## Arrangements

Refer to the [Layout](Layout) topic for details on how client windows are tiled / arranged.

## Above and beneath

By default and in general tiled windows are placed beneath floating windows.

This has to do with the nature of tiled windows occupying the entire workspace area which would
make it difficult to get to other windows that are placed beneath them. As such tiled windows are
arranged at the bottom and floating windows are placed on top.

To be more specific in X no two window are on the same "level"; all windows have a stacking order
which dictates which window is shown on top of others. The point of reference for the window manager
is the primary (first) bar on each monitor. Tiled windows are placed below this bar while floating
windows are placed above it.

A semi-exeption to this rule is that if the [FocusedOnTop](FocusedOnTop) functionality is enabled
then tiled windows will display on top of floating windows as long as they are focused. Once a
tiled window loses focus it is placed back beneath floating windows.

## Indicators

It is possible to have indicators for tiled windows similar to how there are indicators for
floating windows.

This is controlled by the `tiledindicatortype` setting in [config.h](Configuration#indicator-types):

```c
static int tiledindicatortype = INDICATOR_NONE;
```

Refer to the [Bar Indicators](Bar_Indicators) page for options.

## Functions

Here is a list of functions relating to tiled windows.

| Function  | Description  |
|-----------|--------------|
| [dragcfact](dragcfact) | Adjusts the tiled size of a client window compared to other clients within the same area |
| [dragmfact](dragmfact) | Adjusts the master area size of the layout compared to the stack area(s) |
| [dragwfact](dragwfact) | Adjusts the size of the workspace compared to other workspaces when viewing multiple side-by-side |
| [incnmaster](incnmaster) | Increases or decreases the number of clients in the master area |
| [incnstack](incnstack) | Increases or decreases the number of clients in the primary stack area for dual stack layouts |
| [rotatestack](rotatestack) | Rotate all clients around to have the desired client become the master window |
| [inplacerotate](inplacerotate) | Rotates all clients around within their respective area (master or stack) |
| [placedir](placedir) | Directional movement of clients rather than just up and down the stack |
| [placemouse](placemouse) | Change the tiled position of a window using the mouse |
| [pushup](pushup) | Push a client up the client stack on a workspace |
| [pushdown](pushdown) | Push a client down the client stack on a workspace |
| [setcfact](setcfact) | Increases or decreases the the size of the client respective to other client windows in the same area |
| [setmfact](setmfact) | Increases or decreases the the size of the master area |
| [setwfact](setwfact) | Increases or decreases the the size of the workspace relative to other workspaces when viewing multiple |
| [stackpush](stackpush) | Push clients to specific positions in the client stack on a workspace |
| [stackswap](stackswap) | Swap clients at specific positions in the client stack on a workspace |
| [togglefloating](togglefloating) | Makes clients switch between tiled and floating mode |
| [transfer](transfer) | Move a client between master and stack areas while adjusting nmaster |
| [transferall](transferall) | Swap all clients between master and stack areas while adjusting nmaster |
| [zoom](zoom) | Moves the currently selected client to become the new master |

## Functionality

Here is a list of functionality that is directly related to tiled windows.

| Functionality  | Description  |
|----------------|--------------|
| [AutoReduceNmaster](AutoReduceNmaster) | Automatically reduce the number of master clients if one is closed |
| [CenterSizeHintsClients](CenterSizeHintsClients) | Center tiled clients subject to size hints within their tiled area |
| [FocusedOnTop](FocusedOnTop) | Allows focused window to stay on top of other windows |
| [ResizeHints](ResizeHints) | Respect size hints also when windows are tiled |
| [NoBorders](NoBorders) | Show no window border when only one client is shown |
| [SmartLayoutConvertion](SmartLayoutConvertion) | Automatically adjust layout based on monitor orientation when moving a workspace from one monitor to another |
| [SmartGaps](SmartGaps) | Enables no or increased gaps when there is only one visible window |
| [SmartGapsMonocle](SmartGapsMonocle) | Enforces no gaps in monocle layout |

---

Also see the [Floating](Floating) topic.

Back to [Features](Features).
