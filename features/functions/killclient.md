| Function        | Expected argument     | Default keybindings                   |
|-----------------|-----------------------|---------------------------------------|
| killclient      | N/A                   | `Super+q`                             |

The `killclient` function will kill the selected client on the current workspace.

If there are [marked](Marking) clients then the function will kill all marked clients instead of
the selected client.

External command:

```sh
duskc run_command killclient  # kill the selected client on the current workspace
```

Back to [Functions](Functions) > [Window](Window).
