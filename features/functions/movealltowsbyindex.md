| Function           | Expected argument       | Default keybinding                        |
|--------------------|-------------------------|-------------------------------------------|
| movealltowsbyindex | int (workspace index)   | N/A                                       |

The `movealltowsbyindex` function moves all windows on the current workspace to the nth workspace
on the current monitor.

There are no default configuration options for this function, but it can be used to replace the
default behaviour of the `WSKEYS` macro. Refer to this
[guide](How_to_set_up_workspaces_per_monitor) for more details.

External command:

```sh
$ duskc run_command movealltowsbyindex "6"  # move all clients to the 6th workspace on current monitor
```

Also see [clientstomon](clientstomon) and [moveallfromwsbyindex](moveallfromwsbyindex).

Back to [Functions](Functions) > [Workspace](Workspace).
