`Urgent` is an internal flag that is essentially the urgency bit in dwm and is set if:
   - a \_NET\_WM\_DEMANDS\_ATTENTION client message is received for a window or
   - the window manager hints of the window has the urgency hint flag set or
   - if a \_NET\_ACTIVE\_WINDOW client message is received for a windows and the
     [FocusOnNetActive](FocusOnNetActive) is not enabled

The `Urgent` flag is automatically removed when the client window receives focus.

A client marked with the `Urgent` flag as well as the workspace it resides in may be drawn with a
different color scheme depending on the context.

Back to [Features](Features) > [Flags](Flags).
