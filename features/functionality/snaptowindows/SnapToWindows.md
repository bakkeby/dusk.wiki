The `SnapToWindows` functionality will allow for a [floating](Floating) client window to _snap_ to
other floating windows when being [moved](movemouse) or [resized](resizemouse).

This allows for floating windows to be arbitrarily tiled, if so desired.

![SnapToWindows.jpg](features/functionality/snaptowindows/SnapToWindows.jpg)

The distance at which one of the client window edges will snap is controlled via the
[snap](Configuration#snap) setting.

The snap positions take gaps into account where gaps between windows being the average of inner
horizontal and vertical gaps.

If the functionality is disabled then floating windows will snap to workspace and monitor edges
only.

Also see [[SnapToGaps]].

Back to [[Functionality]].
