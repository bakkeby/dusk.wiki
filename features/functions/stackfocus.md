| Function        | Expected argument     | Default keybindings                      |
|-----------------|-----------------------|------------------------------------------|
| stackfocus      | int                   | Listed separately further down           |

The `stackfocus` function allows for focusing on clients at specific positions in the client
stack on a workspace.

This feature occupies a lot of keyboard shortcuts hence it is disabled by default and another
modifier key is also used to avoid clashes with the default `Super` modifier keybindings.

If you want to enable keybindings for this feature then you will need to uncomment the `STACKKEYS`
macro call in [config.h](Configuration#stackkeys) which by default uses `AltGr+Ctrl` as the
modifier.

```c
static Key keys[] = {
	...
//	STACKKEYS(AltGr|Ctrl,                            stackfocus)
	...
```

The keybindings themselves are defined in the `STACKKEYS` macro and this can be expanded if there
is a need to have specific pointers beyond the third position in the stack.

```c
#define STACKKEYS(MOD,ACTION) \
	{ KeyPress,   MOD, XK_j, ACTION, {.i = INC(+1) } }, \
	{ KeyPress,   MOD, XK_k, ACTION, {.i = INC(-1) } }, \
	{ KeyPress,   MOD, XK_s, ACTION, {.i = PREVSEL } }, \
	{ KeyPress,   MOD, XK_w, ACTION, {.i = 0 } }, \
	{ KeyPress,   MOD, XK_e, ACTION, {.i = 1 } }, \
	{ KeyPress,   MOD, XK_a, ACTION, {.i = 2 } }, \
	{ KeyPress,   MOD, XK_z, ACTION, {.i = -1 } },
```

`INC` is a macro that adds the value of 2000 and is used to indicate the position relative to the
current position, i.e. `INC(+1)` means the next position and INC(-1) means the previous position.

`PREVSEL` is a macro that has the value of 3000 and is used to indicate the previously selected
client.

Below is an explanation for what the above keybindings do.

| Default keybindings (when enabled)  | Description                                              |
|-------------------------------------|----------------------------------------------------------|
| `AltGr+Ctrl+w`                      | Focus on the client at the first position in the stack   |
| `AltGr+Ctrl+e`                      | Focus on the client at the second position in the stack  |
| `AltGr+Ctrl+a`                      | Focus on the client at the third position in the stack   |
| `AltGr+Ctrl+z`                      | Focus on the client at the last position the stack       |
| `AltGr+Ctrl+j`                      | Focus on the previous client in the stack                |
| `AltGr+Ctrl+k`                      | Focus on the next client in the stack                    |
| `AltGr+Ctrl+s`                      | Focus on the previously selected client                  |

External commands:

```sh
duskc run_command stackfocus 0     # focus on the client at the first position in the stack
duskc run_command stackfocus 1     # focus on the client at the second position in the stack
duskc run_command stackfocus 2     # focus on the client at the third position in the stack
duskc run_command stackfocus 3     # focus on the client at the fourth position the stack
duskc run_command stackfocus -1    # focus on the client at the last position the stack
duskc run_command stackfocus 1999  # focus on the previous client in the stack
duskc run_command stackfocus 2001  # focus on the next client in the stack
duskc run_command stackfocus 3000  # focus on the previously selected client
```

Tip: this can also be set up with key modes or key chains when using
[sxhkd](https://github.com/baskerville/sxhkd) to handle keybindings.

This is intended to be combined with the [stackpush](stackpush) command.

Also see the [focusstack](focusstack) function.

Back to [Functions](Functions) > [Tiled](Tiled).
