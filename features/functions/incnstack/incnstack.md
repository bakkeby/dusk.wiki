| Function        | Expected argument     | Default keybindings                      |
|-----------------|-----------------------|------------------------------------------|
| incnstack       | int, e.g. `1` or `-1` | `Super+Ctrl+i`, `Super+Ctrl+u`           |

The `incnstack` function increases or decreases the number of clients in the primary stack area
for dual stack layouts.

![incnstack.gif](features/functions/incnstack/incnstack.gif)

More precisely it changes the `nstack` variable for the current [workspace](Workspaces), which is
used by [layouts](Layout) that have dual stack areas (e.g. centered master).

If `nstack` is 0 then clients are divided evenly between the stack areas.

If the layout does not have a dual stack then the value of `nstack` is not taken into account.

The default keybindings are to use `Super+Ctrl+i` to increase `nstack` and `Super+Ctrl+u` to reduce
it.

External commands:

```sh
duskc run_command incnstack 1   # increases the number of clients in the primary stack area by one
duskc run_command incnstack -1  # reduces the number of clients in the primary stack area by one
```

Also see the [incnmaster](incnmaster) function.

Back to [Functions](Functions) > [Tiled](Tiled).
