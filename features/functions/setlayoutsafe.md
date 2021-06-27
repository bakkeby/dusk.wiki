| Function      | Expected argument   | Default keybinding   |
|---------------|---------------------|----------------------|
| setlayoutsafe | pointer or `0`      | N/A                  |

`setlayoutsafe` is an external IPC function that can be used to set a layout via a pointer reference
to the exact layout.

The pointer (address) for the argument is retrieved via the `get_layouts` call to the dusk client:

```sh
$ duskc get_layouts
[
    {
        "symbol": "[]=",
        "address": 94881744048864
    },
    ...

```

Note that these addresses will be different every time the window manager starts.

Additionally passing the value of `0` makes the window manager go back to the previous layout for
the current workspace.

External commands:

```sh
$ duskc run_command setlayoutsafe 94881744048864  # change to tile layout
$ duskc run_command setlayoutsafe 0  # toggle to the previous layout
```
Also see:
   - [setlayout](setlayout)
   - [setlayoutex](setlayoutex)

Back to [Functions](Functions) > [Layout](Layout).
