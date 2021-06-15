The `Centered` flag indicates that a [floating](Floating) window should be placed in the center of
the monitor when launched.

This is the case even when viewing multiple workspaces, i.e. the window will still be placed in the
center of the monitor as opposed to in the center of the workspace area.

There are, however, two exceptions to this:

**1) transient windows are centered within the geometry of the parent window**

This means that a "Save As" dialog window, for example, will often be placed within the main window
itself rather than in the center of the monitor.

A transient window will have the TRANSIENT_FOR X property set by the parent window and not all
applications will set this. If this feature is not working for a specific application then a client
[rule](Client_Rules) that sets the [Transient](Transient) flag can be set up for the launched
window.

It should also be noted that transient windows automatically get the `Centered` flag set.

**2) non-swallowed windows launched via a terminal are centered within the geometry of the terminal**

If a terminal window has the [Terminal](Terminal) flag set then it can [swallow](Swallow) X windows.
If the window is not swallowed due to the [NoSwallow](NoSwallow) flag being set in the client rules
(like for Xephyr as an example) and it is floating, then the window will be centered within the
geometry of the terminal window provided that the height and width are less than that of the
terminal. If the size of the non-swallowed window exceeds that of the terminal then it will be
centered in the middle of the screen as normal.

If the above scenarios is undesirable then the window can also be centered using
a [floatpos](floatpos) rule like this:
```bash
.floatpos = "50% 50%"
```

As per the default configuration the following window types are by default both centered and
floating:
   - dialog
   - utility
   - toolbar
   - splash

For a standalone patch for dwm refer to the [center](https://dwm.suckless.org/patches/center/)
and [alwayscenter](https://dwm.suckless.org/patches/alwayscenter/) patches.

Back to [Features](Features) > [Flags](Flags).