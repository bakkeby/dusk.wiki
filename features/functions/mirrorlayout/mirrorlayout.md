| Function     | Expected argument | Default keybinding |
|--------------|-------------------|--------------------|
| mirrorlayout | N/A               | `Super+Ctrl+m`     |

The `mirrorlayout` function creates a reversed view (mirror) of the current layout.

For master and stack layouts this means that the master and stack areas swap places.

For a centered master layout this means that the two stack areas swap places.

This works for both vertical and horizontal split arrangements.

![mirrorlayout.gif](features/functions/mirrorlayout/mirrorlayout.gif)

External commands:

```sh
$ duskc run_command mirrorlayout  # swaps the left and right sides of the layout
```

Back to [Functions](Functions) > [Layout](Layout).