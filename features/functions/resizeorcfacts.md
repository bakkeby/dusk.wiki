| Function       | Expected argument            | Default keybinding         |
|----------------|------------------------------|----------------------------|
| resizeorcfacts | N/A                          | `Super+right click`        |

The `resizeorcfacts` function is a simple mechansim that:
* uses the [resizemouse](resizemouse) feature when the client is [floating](Floating) and
* uses the [dragcfact](dragcfact) feature when the client is [tiled](Tiled)

The default keybinding to trigger this feature is `Super+right click` on a client window.

**Cons**:
* it sacrifices the `resizemouse` feature of forcing a tiled client to become floating

**Pros**:
* you only need one keybinding to have access to both features which
* makes for a much more intuitive interaction with windows using the mouse

Back to [Functions](Functions) > [Floating](Floating).
