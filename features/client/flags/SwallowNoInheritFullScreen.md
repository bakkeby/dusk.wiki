If a child window [swallows](Swallow) a terminal then by default it will inherit the terminal's
size and position.

Likewise the terminal window will inherit the size and position of the child window when it is
being [unswallowed](unswallow). This also applies for the fullscreen state.

If desirable it is possible to prevent a specific window, or terminal window, from inheriting the
fullscreen state of the accompanying window on swallow / unswallow. This can be done by adding the
`SwallowNoInheritFullScreen` flag which can be set via client [rules](Client_Rules).

Back to [[Features]] > [[Flags]] > [[Swallow]].
