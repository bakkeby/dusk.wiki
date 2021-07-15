| Function        | Expected argument     | Default keybindings                      |
|-----------------|-----------------------|------------------------------------------|
| incnmaster      | int, e.g. `1` or `-1` | `Super+i`, `Super+u`                     |

The `incnmaster` function increases or decreases the number of clients in the master area.

![incnmaster.gif](features/functions/incnmaster/incnmaster.gif)

More precicely it changes the [nmaster](Configuration#nmaster) variable for the current
[workspace](Workspaces), which is used by most [layouts](Layout) that have more than one client
area.

If `nmaster` is 0 then only the stack area will be shown. This is also true for dual stack layouts
such as centered master layouts.

Not all layouts take `nmaster` into account, for example the monocle or fibonacci layouts.

The default keybindings are to use `Super+i` to increase `nmaster` and `Super+u` to reduce it.

External commands:

```sh
duskc run_command incnmaster 1   # increases the number of clients in the master area by one
duskc run_command incnmaster -1  # reduces the number of clients in the master area by one
duskc run_command incnmaster 3   # increases the number of clients in the master area by three
```

Also see the [incnstack](incnstack) function.

Back to [Functions](Functions) > [Tiled](Tiled).
