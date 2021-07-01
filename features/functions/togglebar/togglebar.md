| Function     | Expected argument | Default keybinding  |
|--------------|-------------------|---------------------|
| togglebar    | N/A               | `Super+b`           |

The `togglebar` function toggles the display of the bar on and off for the current monitor.

![togglebar.gif](features/functions/togglebar/togglebar.gif)

This feature is on a per monitor basis and affects all bars on the active monitor.
Layout arrangements will automatically adapt to the space available.

There is no concept of the bar being visible on some workspaces and others not.

External command:

```sh
duskc run_command togglebar  # toggle the display of the bar for the current monitor
```

Back to [Functions](Functions) > [Bar](Bar).
