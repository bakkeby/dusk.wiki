`RestoreFakeFullScreen` is an internal flag that is set when a client window that is in
[fake fullscreen](FakeFullScreen) goes into actual [fullscreen](FullScreen). When the window exits
actual fullscreen this flag indicates that fake fullscreen should be restored for the window.

In short it is a helper flag that allows a window to transition between fake fullscreen and
fullscreen modes.

The `RestoreFakeFullScreen` flag can be combined with the `FullScreen` flag in client rules if the
window should start in fullscreen and exit to fake fullscreen afterwards.

Back to [Features](Features) > [Flags](Flags).