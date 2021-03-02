The `moveorplace` function, credit to [jzbor](https://github.com/jzbor)
\[[ref](https://github.com/bakkeby/patches/issues/20)\], is a simple mechansim that:
* uses the [movemouse](movemouse) feature when the client is _floating_ and
* uses the [placemouse](placemouse) feature when the client is _tiled_

The default keybinding to trigger this feature is `Super+left click` on a client window.

**Cons**:
* it sacrifices the `mousemove` feature of forcing a tiled client to become floating

**Pros**:
* you only need one keybinding to have access to both features which
* makes for a much more intuitive interaction with windows using the mouse
