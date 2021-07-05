| Function        | Expected argument     | Default keybindings                   |
|-----------------|-----------------------|---------------------------------------|
| removescratch   | pointer to command    | `Super+Ctrl+Shift+<scratchkey>`       |

The `removescratch` function allows for the removal of a scratchpad assignment for the selected
client.

This can only be used for the dedicated scratch keys set up in the configuration file.

If the selected client is not assigned to a scratchpad then calling the function will have no
effect.

See [setscratch](setscratch) for assigning a scratchpad to the selected client.

There are no external commands for this function.

Back to [Functions](Functions) > [Scratchpads](Scratchpads).
