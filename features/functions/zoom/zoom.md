| Function      | Expected argument     | Default keybinding         |
|---------------|-----------------------|----------------------------|
| zoom          | N/A                   | `Super+Alt+m`              |

The `zoom` function moves the currently selected client to become the new master.

In practice the master client and the currently selected client swap places. If the currently
selected client is the master client then it will swap places with the previously swapped client.

The position of other visible clients remain intact as part of this operation.

![zoom.gif](features/functions/zoom/zoom.gif)

This feature is also available using the mouse by:
   - `Super+middle click` on the window itself or
   - `middle click` on the window title

External command:

```sh
duskc run_command zoom
```

Back to [Functions](Functions) > [Tiled](Tiled).
