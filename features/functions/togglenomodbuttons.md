| Function             | Expected argument | Default keybinding         |
|----------------------|-------------------|----------------------------|
| togglenomodbuttons   | N/A               | `Ctrl+Alt+Tab`             |

The `togglenomodbuttons` function toggles the [AllowNoModifierButtons](AllowNoModifierButtons)
functionality on and off globally and re-grabs the button bindings for the selected window.

The underlying functionality allows for certain mouse actions to be performed using the mouse alone
without the need to hold down a modifier button.

For certain applications or use-cases the buttons may be needed to perform certain actions, e.g.
like using the back or forward buttons, hence the `togglenomodbuttons` function allows for the
feature to be turned on or off as needed.

External command:

```sh
$ duskc run_command togglenomodbuttons  # enables or disables the use of button bindings that have no modifiers
```

Also see the [OnlyModButtons](OnlyModButtons) flag.

Back to [Functions](Functions) > [Window](Window).
