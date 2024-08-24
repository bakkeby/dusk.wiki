The `SnapToGaps` functionality will allow for a [floating](Floating) client window to _snap_ to
the outer gaps of the workspace when being [moved](movemouse) or [resized](resizemouse).

This also applies when using [[floatpos]] to position a floating window.

The distance at which one of edges will snap is controlled via the [snap](Configuration#snap)
setting.

If the functionality is disabled then floating windows will snap to workspace and monitor edges
only.

It should be noted that if the [[BarPadding]] functionality is enabled then client windows will
still snap to the value of the `sidepad` and `vertpad` configuration items, which may be the same
value as the outer gaps. It will still be possible to move the window beyond that to make it touch
the monitor or bar edge.

Also see [[SnapToWindows]].

Back to [[Functionality]].
