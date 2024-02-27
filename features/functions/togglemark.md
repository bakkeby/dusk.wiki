| Function        | Expected argument     | Default keybinding                    |
|-----------------|-----------------------|---------------------------------------|
| togglemark      | N/A                   | `Super+m`                             |

The `togglemark` function allows for the selected client to be marked or unmarked for group action
depending on the current state.

![togglemark.gif](features/functions/togglemark.gif)

External command:

```sh
$ duskc run_command togglemark  # marks or unmarks the currently selected client
```

For explicit marking the [[mark]] and [[unmark]] functions can be used.

Back to [[Functions]] > [[Marking]].
