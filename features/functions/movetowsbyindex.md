| Function        | Expected argument       | Default keybinding                        |
|-----------------|-------------------------|-------------------------------------------|
| movetowsbyindex | int (workspace index)   | N/A                                       |

The `movetowsbyindex` function moves the currently active window to the nth workspace on the
current monitor.

There are no default configuration options for this function, but it can be used to replace the
default behaviour of the `WSKEYS` macro. Refer to this
[guide](How_to_set_up_workspaces_per_monitor) for more details.

External command:

```sh
$ duskc run_command movetowsbyindex "6"  # move the selected client to the 6th workspace
```

Also see [clienttomon](clienttomon) and [sendtowsbyindex](sendtowsbyindex).

Back to [Functions](Functions) > [Workspace](Workspace).
