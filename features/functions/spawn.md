| Function        | Expected argument                | Default keybindings                      |
|-----------------|----------------------------------|------------------------------------------|
| spawn           | list of strings (execvp command) | `Super+d`, `Super+enter`                 |

The `spawn` function is used to start new processes.

This is used:
   - directly via keybindings to open specific programs
   - internally when spawning [scratchpads](Scratchpads)
   - internally when using the [riospawn](riospawn) feature

The `Super+d` keybinding launches [dmenu](System#launcher) via the `spawn` function.

The `Super+enter` keybinding opens a [terminal](System#terminal) window via the `spawn` function.

The argument is a list of strings that make up an execvp command, which basically just means that
the command and command line arguments are separate strings.

Additionally the first value in the list is reserved for the scratchkey string, which should be
`NULL` for non-scratchpad commands.

Synopsis:

```c
/* Scratch/Spawn commands:      scratchkey, command, argument, argument, ..., NULL */
static const char *mycmd[]  = { NULL,       command, argument, argument, ..., NULL };
```

Example implementations:

```c
static const char *spcmd[] = {"w", "st", "-n", "spterm (w)", "-g", "120x34", NULL };
static const char *statusclickcmd[] = { NULL, "/path/to/statusclick", NULL };
```

Also see the [SpawnCwd](SpawnCwd) functionality.

There are no external commands for this function.

---

NB: While it is perfectly fine to bind application keybindings within the window manager using the
`spawn` function you may want to consider moving your application keybindings to an external key
handler such as [sxhkd](https://github.com/baskerville/sxhkd).

The benefits are that:
   - setting up keybindings is both easier and more flexible
   - application keybindings can be changed without the need to recompile or restart the window
     manager
   - the application keybindings are retained if you try out another window manager

---

Back to [Functions](Functions) > [Window](Window).
