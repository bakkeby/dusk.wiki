The `Swallow` functionality allows terminal windows marked with the [Terminal](Terminal) flag to
"swallow" X windows being started from the command line.

The idea of window swallowing is known from Plan 9's windowing system `rio`.

As an example running `xclock` from a terminal will normally open an X window showing a clock
leaving the terminal in a "useless" state where it is just waiting on the command to finish. The
`Swallow` functionality in this scenario allows the `xclock` window to take the place of the
terminal.

![swallow.gif](https://github.com/bakkeby/patches/wiki/dwm/swallow/swallow.gif)

For terminal programs where the swallowing is undesirable the feature can be disabled on a per
client basis by setting the [NoSwallow](NoSwallow) flag via client [rules](Client_Rules).

A typical example of this being the `xev` (Event Tester) program where you still need to see what
the application outputs to the terminal.

The size hints of the window being swallowed does not affect the size hints of the terminal and
vice versa. This is achieved by keeping the two as entirely separate clients and one just takes the
other's place in the client list.

A side effect of this is that if the terminal window is [floating](Floating) then the size and
position of the swallowed client may not be the same because the new window could be sending
ConfigureRequest events to specify its desired size and position.

It is possible to ignore configure events fully or partially using flags such as:
   - [IgnoreCfgReq](IgnoreCfgReq) - to ignore all configure requests for the client
   - [IgnoreCfgReqPos](IgnoreCfgReqPos) - to ignore the x and y coordinates of the request
   - [IgnoreCfgReqSize](IgnoreCfgReqSize) - to ignore the size attributes of the request

If the [SwallowFloating](SwallowFloating) functionality is disabled then windows that are floating
will *not* be swallowed by the terminal unless they are also [ruled](Ruled).

## Functions

Here is a list of functions relating to window swallowing.

| Function  | Description  |
|-----------|--------------|
| [swallow](swallow_function) | Force the selected client to swallow all marked clients |
| [swallowmouse](swallowmouse) | Allows for one window to swallow another using the mouse |
| [unswallow](unswallow) | Force the selected client to unswallow the most recently swallowed client |

## Functionality

Here is a list of functionality that is related to window swallowing.

| Functionality  | Description  |
|----------------|--------------|
| `Swallow` | Enables window swallowing |

## Flags

Here is a list of flags that related to window swallowing.

| Flag   | Description   |
|--------|---------------|
| [Terminal](Terminal) | Indicates that the client is a terminal, used by swallow |
| [NoSwallow](NoSwallow) | Indicates that the client should never be swallowed if launched by a terminal |

----

**Additional notes**

The window swallowing functionality requires dwm to walk the process tree, which inherently is an
OS-specific task.

Only terminals created by local processes can swallow windows, and only windows created by local
processes can be swallowed automatically.

As an example it is not possible to simply mark a file manager like Nautilus as being a terminal and
expecting it to swallow windows when opening documents or other files using it. This is because in
most cases file managers like this act as daemons which means that new windows opened will not be
descendants of the file manager. In other words the file manager will not be the parent process
of the new window, hence the swallow mechanism will not work.

You may also want to look at [devour](https://github.com/salman-abedin/devour) which is a WM
agnostic tool for window swallowing.

----

Back to [Functionality](Functionality).
