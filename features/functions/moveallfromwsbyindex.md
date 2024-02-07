| Function             | Expected argument       | Default keybinding                        |
|----------------------|-------------------------|-------------------------------------------|
| moveallfromwsbyindex | int (workspace index)   | N/A                                       |

The `moveallfromwsbyindex` function moves all windows from the nth workspace on the current
monitor to the current workspace.

There are no default configuration options for this function, but it can be used to replace the
default behaviour of the `WSKEYS` macro. Refer to this
[guide](How_to_set_up_workspaces_per_monitor) for more details.

External command:

```sh
$ duskc run_command moveallfromwsbyindex "6"  # move all clients from the 6th workspace to current
```

Also see [clientstomon](clientstomon) and [movealltowsbyindex](movealltowsbyindex).

Back to [Functions](Functions) > [Workspace](Workspace).
