| Function        | Expected argument     | Default keybindings                   |
|-----------------|-----------------------|---------------------------------------|
| killunsel       | N/A                   | N/A                                   |

The `killunsel` function will kill all clients on the selected workspace except the selected client.

In the below example the orange client is the selected one and the violet clients are killed.

![killunsel.gif](features/functions/killunsel/killunsel.gif)

There are no default keybindings for this function.

External command:

```sh
duskc run_command killunsel  # kill all except the selected client on the current workspace
```

Back to [Functions](Functions) > [Window](Window).
