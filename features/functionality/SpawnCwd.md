The `SpawnCwd` functionality, when enabled, sets the working directory of a spawned window to that
of the currently selected client.

This is often used when spawning new terminals so that they start in the directory of the file
currently being worked on.

This is exactly the same functionality as what the
[spawn_cwd](https://dwm.suckless.org/patches/spawn_cwd/) patch for dwm offers and it should be noted
that it is essentially a hack that tries to work out the path based on the window title.

This means that 1) this feature will only work for programs that are configured and spawned from
within the window manager and 2) this will only work if the window title includes a path.

<!--

In principle it is possible to achieve this with an independent standalone script that looks up the
current working directory of the process associated with the currently focused window ID. The
complication with this strategy, however, is that one can't _reliably_ identify the the process
that holds the current working directory of the program.

-->

Back to [Functionality](Functionality).
