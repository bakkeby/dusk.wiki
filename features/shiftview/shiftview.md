In **dwm** there are a few options when it comes to navigating through the available tags without
referencing individual tags using specific keybindings (i.e. `MOD+<1-9>`).

One of these is called [focusadjacenttag](https://dwm.suckless.org/patches/focusadjacenttag/) which
lets the user move to the tag on the immediate left or the immediate right of the current tag.

Then there is a patch called
[shiftview](https://github.com/chau-bao-long/dotfiles/blob/master/suckless/dwm/shiftview.diff) which
shifts all selected tags either left or right. The shift is circular which means that if the
selected tag is 1 and you shift left then the 9th tag will be selected.

Then there is a variant of this patch called
[shiftviewclients](https://github.com/bakkeby/patches/wiki/shiftviewclients) which works similarly
to the `shiftview` patch, but tags without clients are skipped.

---

In **dawn** the `shiftview` function exists, but it has no default keybindings (although they can
be set if you need them).

The `shiftviewclients` function exists and has the keybinding of `Super-comma` to shift the selected
tags left and `Super-period` to shift the selected tags right.

Both of these can be triggered externally using the dawn client (`dawnc`).

```sh
dawnc run_command shiftview -1
dawnc run_command shiftview 1
dawnc run_command shiftviewclients -1
dawnc run_command shiftviewclients 1
```

---

In **dusk** the `viewwsdir` function offers similar behaviour to that of the `shiftview` and
`shiftviewclients` patches for dwm.

The default keybindings of `Super+Ctrl+comma` and `Super+Ctrl+period` views the workspace on the
immediate left and right of the current workspace on the current monitor. This is similar to the
behaviour of the `shiftview` function.

![shiftview.gif](features/shiftview/shiftview.gif)

The default keybindings of `Super+comma` and `Super+period` views the next non-empty workspace on
the left and right of the current workspace on the current monitor. This is similar to the
behaviour of the `shiftviewclients` function.

![shiftview.gif](features/shiftview/shiftviewclients.gif)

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