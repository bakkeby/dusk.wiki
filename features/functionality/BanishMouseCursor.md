The `BanishMouseCursor` functionality allows for the mouse cursor to automatically hide when the
user uses the keyboard.

This gives behaviour similar to that what [xbanish](https://github.com/jcs/xbanish) and
[unclutter](https://wiki.archlinux.org/title/unclutter) offer.

When the mouse cursor is hidden it is placed in the top right corner of the active monitor.

The mouse cursor will be automatically restored when moved.

The functionality depends on two optional libraries:
   - libxfixes
   - libxi

To enable this dusk will need to be compiled with these optional libraries. This is accomplished
by uncommenting the corresponding lines in `config.mk`:

```tcl
# Optional dependency on libxi for mouse related features
#HAVE_LIBXI = -DHAVE_LIBXI=1
#XINPUTLIBS = -lXi
#XFIXESLIBS = -lXfixes
 ```

Without this the `BanishMouseCursor` functionality will have no effect.

The benefit of having this functionality integrated into the window manager is that it allows for
a more seamless integration for example in relation to cursor [warping](Warp) or other operations
involving the mouse.

Back to [Functionality](Functionality).
