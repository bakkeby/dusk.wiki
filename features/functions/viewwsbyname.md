| Function        | Expected argument       | Default keybinding                        |
|-----------------|-------------------------|-------------------------------------------|
| viewwsbyname    | string (workspace name) | `Super+<number>`                          |

The `viewwsbyname` function changes the view to the workspace with a given name.

The default configuration is such that the keybinding of `Super+6` will change the view to workspace
6.

External command:

```sh
$ duskc run_command viewwsbyname "6"  # view workspace 6
```

Back to [Functions](Functions) > [Workspace](Workspace).
