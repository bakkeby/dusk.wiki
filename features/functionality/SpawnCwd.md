The `SpawnCwd` functionality, when enabled, sets the working directory of a spawned window to that
of the currently selected client.

This is often used when spawning new terminals so that they start in the directory of the file
currently being worked on.

This is exactly the same functionality as what the
[spawn_cwd](https://dwm.suckless.org/patches/spawn_cwd/) patch for dwm offers and it should be noted
that it is essentially a hack that tries to work out the path based on the window title.

This means that 1) this feature will only work for programs that are configured and spawned from
within the window manager and 2) this will only work if the window title includes a path.

If you are interested in this then you may also want to have a look at
[xcwd](https://github.com/schischi/xcwd) which is a standalone program that simply prints out the
current working directory of the currently focused X window. This can then be used to start
individual programs with that working directory.

<!--

In principle it is possible to achieve this with an independent standalone script that looks up the
current working directory of the process associated with the currently focused window ID. The
complication with this strategy, however, is that one can't _reliably_ identify the the process
that holds the current working directory of the program.

xcwd is a program doing exactly that and in the non-presence of a WM_PID property it assumes the
process ID based on window class, etc. Still, after having the process ID and being able to read
/proc/<pid>/cwd one might find that this is often not that useful as many GUI applications, even
IDEs and editors, do not actually use the working directory in the way you might expect.

-->

Back to [Functionality](Functionality).
