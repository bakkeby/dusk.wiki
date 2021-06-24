In **dusk** the `viewwsdir` function offers similar behaviour to that of the `shiftview` and
`shiftviewclients` patches for dwm.

The default keybindings of `Super+Ctrl+comma` and `Super+Ctrl+period` views the workspace on the
immediate left and right of the current workspace on the current monitor. This is similar to the
behaviour of the `shiftview` function.

![viewwsdir.gif](features/functions/viewwsdir/viewwsdir.gif)

The default keybindings of `Super+comma` and `Super+period` views the next non-empty workspace on
the left and right of the current workspace on the current monitor. This is similar to the
behaviour of the `shiftviewclients` function.

![viewwsdirclients.gif](features/functions/viewwsdir/viewwsdirclients.gif)

The limitations for both of these is that they only apply
1) to workspaces assigned to the current
monitor and
2) to the currently selected workspace (regardless of whether multiple workspaces are
being viewed)

Both of these can be triggered externally using the dusk client (`duskc`).

```sh
duskc run_command viewwsdir -1
duskc run_command viewwsdir 1
duskc run_command viewwsdir -2
duskc run_command viewwsdir 2
```