The `StackerIcons` functionality complements the [[stacker]] utilities by adding keyboard shortcut
hints in the window titles.

When enabled the `stackericons` array in the configuration controls what hints are shown.

```c
static const StackerIcon stackericons[] = {
	{ "[j] ", {.i = INC(+1) } },
	{ "[k] ", {.i = INC(-1) } },
	{ "[s] ", {.i = PREVSEL } },
	{ "[w] ", {.i = 1 } },
	{ "[e] ", {.i = 2 } },
	{ "[a] ", {.i = 3 } },
	{ "[z] ", {.i = LASTTILED } },
};
```

In principle this should mirror the the bindings in the [STACKKEYS](Configuration#stackkeys) macro,
but hints like `INC(+1)` can be omitted if so desired.

The functionality should work just fine with traditional stacker bindings, although in practice
the benefit may be more apparent with a [master stacker](stacker#master-stacker) setup.

At the face of it the configuration may look self-explanatory; the text on the left is the keyboard
shortcut hint that is added to the window title while the thing in the braces on the right is the
same argument that is listed in the `STACKKEYS` macro.

There is a bit more to this than that though.

In the default configuration the icons (hints) have a trailing space - this is to add a space
between the hint and the window title. What this specifically implies is that the hints are added
as a _prefix_ in the window title.

If the [[WinTitleIcons]] functionality is enabled then the icon will be to the left of this prefix.

It is possible to make the stacker icons appear as a _suffix_ (to the right of the window title) by
adding a third value (`1`) to the list, e.g.

```c
static const StackerIcon stackericons[] = {
	{ " [j]", {.i = INC(+1) }, 1 },
	{ " [k]", {.i = INC(-1) }, 1 },
	{ " [s]", {.i = PREVSEL }, 1 },
	{ " [w]", {.i = 1 }, 1 },
	{ " [e]", {.i = 2 }, 1 },
	{ " [a]", {.i = 3 }, 1 },
	{ " [z]", {.i = LASTTILED }, 1 },
};
```

This comes from the `StackerIcon` struct that has that third field (which when omitted will
default to 0).

```c
typedef struct {
	char *icon;
	Arg arg;
	int pos; /* indicates that the icon is to be added as a prefix (0) or suffix (1) */
} StackerIcon;
```

The disadvantage of having the hint as a suffix is that if the window title is too long then it
will be cut off and the hint will not be visible. Because of this the default configuration favours
adding the icons as a prefix.

Stacker hints will only show for the active workspace and never for the selected client.

Something worth noting is that [[status2d]] markup can be used to decorate the stacker icons.

This could be used, for example, to add a distinct colour for the key:

```c
static const StackerIcon stackericons[] = {
	{ "[^c#dd9090^j^d^] ", {.i = INC(+1) } },
	{ "[^c#dd9090^k^d^] ", {.i = INC(-1) } },
	{ "[^c#dd9090^s^d^] ", {.i = PREVSEL } },
	{ "[^c#dd9090^w^d^] ", {.i = 1 } },
	{ "[^c#dd9090^e^d^] ", {.i = 2 } },
	{ "[^c#dd9090^a^d^] ", {.i = 3 } },
	{ "[^c#dd9090^z^d^] ", {.i = LASTTILED } },
};
```

![stackericons.png](features/functionality/stackericons/stackericons.png)

Back to [[Functionality]].
