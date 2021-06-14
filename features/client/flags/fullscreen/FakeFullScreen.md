`FakeFullScreen` is a flag that can be set via client [rules](Client_rules) and if set it means
that when a window goes into fullscreen mode then it will do so within the respective tiled area
that is allocated to it. In short the window is allowed to go fullscreen in windowed mode.

![fakefullscreen.gif](features/client/flags/fullscreen/fakefullscreen.gif)

Tip: you can combine the `FakeFullScreen` and [FullScreen](FullScreen) flags in a client rule to
have it start in fake fullscreen mode, as seen above.

For standalone patches for dwm refer to:
   - [fakefullscreen](https://dwm.suckless.org/patches/fakefullscreen/)
   - [fakefullscreenclient](https://github.com/bakkeby/patches/wiki/fakefullscreenclient)
   - [fullscreen-compilation](https://github.com/bakkeby/patches/wiki/fullscreen-compilation)
   - [selectivefakefullscreen](https://dwm.suckless.org/patches/selectivefakefullscreen/)

Back to [Features](Features) > [Flags](Flags).
