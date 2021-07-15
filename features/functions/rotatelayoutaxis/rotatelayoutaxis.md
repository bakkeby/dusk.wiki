| Function          | Expected argument                          | Default keybindings             |
|-------------------|--------------------------------------------|---------------------------------|
| rotatelayoutaxis  | `-4`, `-3`, `-2`, `-1`, `1`, `2`, `3`, `4` | Listed separately further down  |

The `rotatelayoutaxis` function cycles through the various layout axes in a flextile-deluxe
[layout](Layout).

There are four axes to consider:
   - the layout split (1)
   - the arrangement for the master area (2)
   - the arrangement for the primary stack area (3)
   - the arrangement for the secondary stack area (4)

## The layout split

The default tile layout is split vertically - you have the master window on the left and the stack
on the right.

Then you have other layouts such as the bottom stack layouts where the layout is split
horizontally - you have the master window at the top and the stack at the bottom.

In flextile-deluxe the layout consists of first a split and then one or more areas that have their
own arrangement.

The possible splits are:

| Split                       | Description                                   |
|-----------------------------|-----------------------------------------------|
| No split                    | A no master and stack layout                  |
| Vertical                    | Master stack vertical split                   |
| Horizontal                  | Master stack horizontal split                 |
| Centered vertical           | Centered master vertical split                |
| Centered horizontal         | Centered master horizontal split              |
| Vertical dual stack         | Master stack vertical split with dual stack   |
| Horizontal dual stack       | Master stack vertical split with dual stack   |
| Floating master             | Fake floating master                          |

By default the layout splits will reduce if there are not enough clients to cover all areas.
What this means is that if a vertical split is used, as in the default tile layout for example, and
there is only one client then that client, or more more specifically the *master* area, will take up
the entire workspace.

Similarly if a centered master layout is used that has three areas (master, primary stack and
secondary stack) and there are only two clients then the layout will reduce to a vertical split with
only a master and stack area.

If the number of clients in the master area, controlled by the [nmaster](Configuration#nmaster)
value, is 0 then the layout will reduce to a "no split" layout only showing the (primary) stack
area. See the [incnmaster](incnmaster) function for more information on `nmaster`.

Then there are **fixed** versions of the above splits which do not reduce regardless of the number
of clients.

| Split                       | Description                                         |
|-----------------------------|-----------------------------------------------------|
| Fixed vertical              | Fixed master stack vertical split                   |
| Fixed horizontal            | Fixed master stack horizontal split                 |
| Fixed centered vertical     | Fixed centered master vertical split                |
| Fixed centered horizontal   | Fixed centered master horizontal split              |
| Fixed vertical dual stack   | Fixed master stack vertical split with dual stack   |
| Fixed horizontal dual stack | Fixed master stack vertical split with dual stack   |
| Fixed floating master       | Fixed fake floating master                          |

These are primarily intended for superwide monitors where it may be a disadvantage to have a master
window take up the entirety of the screen when it first opens.

| Default keybindings        | Description                                                         |
|----------------------------|---------------------------------------------------------------------|
| `Super+[`                  | Cycle through the available layout splits (counter-clockwise)       |
| `Super+]`                  | Cycle through the available layout splits (clockwise)               |

![rotatelayoutaxis_1.gif](features/functions/rotatelayoutaxis/rotatelayoutaxis_1.gif)

## The master area arrangement

Each area in a layout split have their own arrangement. Clients can be arranged as columns or rows,
or they can be arranged in more complex constellations such as in the fibonacci or tatami layouts.

The possible arrangements are:

| Arrangement           | Description                                                                           |
|-----------------------|---------------------------------------------------------------------------------------|
| Top to bottom         | Clients arrange vertically                                                            |
| Left to right         | Clients arrange horizontally                                                          |
| Monocle               | Clients arrange in deck / monocle mode                                                |
| Gapplessgrid          | Clients arrange in a gappless grid (original formula)                                 |
| Gapplessgrid (cfacts) | Clients arrange in a gappless grid that takes cfacts into account                     |
| Gapplessgrid alt1     | Clients arrange in a gappless grid (alt. 1, fills rows first, cfacts for rows)        |
| Gapplessgrid alt2     | Clients arrange in a gappless grid (alt. 2, fills columns first, cfacts for columns)  |
| Gridmode              | Clients arrange in a grid                                                             |
| Horizgrid             | Clients arrange in a horizontal grid                                                  |
| Dwindle               | Clients arrange in fibonacci dwindle mode                                             |
| Dwindle (cfacts)      | Clients arrange in fibonacci dwindle mode and takes cfacts into account               |
| Spiral                | Clients arrange in fibonacci spiral mode                                              |
| Spiral (cfacts)       | Clients arrange in fibonacci spiral mode and takes cfacts into account                |
| Tatami                | Clients arrange as tatami mats                                                        |
| Tatami (cfacts)       | Clients arrange as tatami mats that takes cfacts into account                         |

These arrangements can be used in all areas. Some variants take `cfacts` into account, see
the [setcfact](setcfact) function for more information on that.

| Default keybindings | Description                                                                             |
|---------------------|-----------------------------------------------------------------------------------------|
| `Super+Alt+[`       | Cycle through the available tiling arrangements for the master area (counter-clockwise) |
| `Super+Alt+]`       | Cycle through the available tiling arrangements for the master area (clockwise)         |

![rotatelayoutaxis_2.gif](features/functions/rotatelayoutaxis/rotatelayoutaxis_2.gif)

## Primary stack area arrangement

Superfluous clients that do not fit into the master area overflow to the primary stack area and
in turn the secondary stack area if a dual stack split is used.

| Default keybindings | Description                                                                                    |
|---------------------|------------------------------------------------------------------------------------------------|
| `Super+Shift+[`     | Cycle through the available tiling arrangements for the primary stack area (counter-clockwise) |
| `Super+Shift+]`     | Cycle through the available tiling arrangements for the primary stack area (clockwise)         |

![rotatelayoutaxis_3.gif](features/functions/rotatelayoutaxis/rotatelayoutaxis_3.gif)

## Secondary stack area arrangement

When dual stack splits are used superfluous clients that do not fit into the master area overflow to
both the primary and the secondary stack areas.

Clients are divided evenly between the primary and secondary stack areas if `nstack` is 0, otherwise
the value indicates the number of clients in the primary stack area. See the [incnstack](incnstack)
function for more information on that.

| Default keybindings | Description                                                                                      |
|---------------------|--------------------------------------------------------------------------------------------------|
| `Super+Ctrl+[`      | Cycle through the available tiling arrangements for the secondary stack area (counter-clockwise) |
| `Super+Ctrl+]`      | Cycle through the available tiling arrangements for the secondary stack area (clockwise)         |

![rotatelayoutaxis_4.gif](features/functions/rotatelayoutaxis/rotatelayoutaxis_4.gif)

## External commands

```sh
duskc run_command rotatelayoutaxis 1   # cycle through available layout splits (horizontal, vertical, centered, no split, etc.) (clockwise)
duskc run_command rotatelayoutaxis -1  # cycle through available layout splits (horizontal, vertical, centered, no split, etc.) (counter-clockwise)
duskc run_command rotatelayoutaxis 2   # cycle through available tiling arrangements for the master area (clockwise)
duskc run_command rotatelayoutaxis -2  # cycle through available tiling arrangements for the master area (counter-clockwise)
duskc run_command rotatelayoutaxis 3   # cycle through available tiling arrangements for the primary (first) stack area (clockwise)
duskc run_command rotatelayoutaxis -3  # cycle through available tiling arrangements for the primary (first) stack area (counter-clockwise)
duskc run_command rotatelayoutaxis 4   # cycle through available tiling arrangements for the secondary stack area (clockwise)
duskc run_command rotatelayoutaxis -4  # cycle through available tiling arrangements for the secondary stack area (counter-clockwise)
```

Also see the [setlayoutaxisex](setlayoutaxisex) function.

Back to [Functions](Functions) > [Layout](Layout).
