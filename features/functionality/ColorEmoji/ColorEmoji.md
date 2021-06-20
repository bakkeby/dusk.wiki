The `ColorEmoji` functionality enables support for using colour emoji in the bar, sort of.

![ColorEmoji.jpg](features/functionality/ColorEmoji/ColorEmoji.jpg)

Technically all the functionality does is removing a workaround for a bug in Xft (the X Font
library) which causes a BadLength error when trying to draw a colour glyph
\[[ref](https://bugzilla.redhat.com/show_bug.cgi?id=1498269)\]
\[[ref](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=916349)\]
\[[ref](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=916349)\].

To enable this you will need an updated Xft library that can handle glyphs with colour - otherwise
the BadLength error will cause the window manager to crash.

A long term fix for the libxft library is pending approval of this pull request:
   - https://gitlab.freedesktop.org/xorg/lib/libxft/-/merge_requests/1

If you are on an arch based system then you can install the
[libxft-bgra](https://aur.archlinux.org/packages/libxft-bgra/) package from the AUR.

If you are on any other system then either compile Xft manually or wait for the Xft library to be
updated via official channels (this will likely take some years).

Additionally, once you have an updated Xft library that supports BGRA, you will need to use a font
that has colour emoji. The Noto Color Emoji font is a good one to start out with.

Also note that the size of the emojis depends on the font size, so you may need to use a different
font size for the emoji font compared to what you use for other fonts in order for emojis to look
about the same size as the rest of the text.

Back to [Functionality](Functionality).
