| Function        | Expected argument     | Default keybindings                      |
|-----------------|-----------------------|------------------------------------------|
| stackpush       | int                   | Listed separately further down           |

The `stackpush` function allows for clients to be to pushed to specific positions in the client
stack on a workspace.

This feature occupies a lot of keyboard shortcuts hence it is disabled by default and another
modifier key is also used to avoid clashes with the default `Super` modifier keybindings.

If you want to enable keybindings for this feature then you will need to uncomment the `STACKKEYS`
macro call in [config.h](Configuration#stackkeys) which by default uses `AltGr+Ctrl+Shift` as the
modifier.

```c
static Key keys[] = {
	...
//	STACKKEYS(AltGr|Ctrl|Shift,                      stackpush)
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

| Default keybindings (when enabled)  | Description                                          |
|-------------------------------------|------------------------------------------------------|
| `AltGr+Ctrl+Shift+w`                | Push the client to the first position in the stack   |
| `AltGr+Ctrl+Shift+e`                | Push the client to the second position in the stack  |
| `AltGr+Ctrl+Shift+a`                | Push the client to the third position in the stack   |
| `AltGr+Ctrl+Shift+z`                | Push the client to the last position the stack       |
| `AltGr+Ctrl+Shift+j`                | Push the client down the stack                       |
| `AltGr+Ctrl+Shift+k`                | Push the client up the stack                         |
| `AltGr+Ctrl+Shift+s`                | Push the client to the previously selected client    |

External commands:

```sh
duskc run_command stackpush 0     # push the client to the first position in the stack
duskc run_command stackpush 1     # push the client to the second position in the stack
duskc run_command stackpush 2     # push the client to the third position in the stack
duskc run_command stackpush 3     # push the client to the fourth position the stack
duskc run_command stackpush -1    # push the client to the last position the stack
duskc run_command stackpush 1999  # push the client up the stack
duskc run_command stackpush 2001  # push the client down the stack
duskc run_command stackpush 3000  # push the client to the previously selected client
```

Tip: this can also be set up with key modes or key chains when using
[sxhkd](https://github.com/baskerville/sxhkd) to handle keybindings.

This is intended to be combined with the [stackfocus](stackfocus) command.

Also see the [pushup](pushup) and [pushdown](pushdown) functions.

Back to [Functions](Functions) > [Tiled](Tiled).
