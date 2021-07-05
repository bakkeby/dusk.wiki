| Function        | Expected argument       | Default keybinding                        |
|-----------------|-------------------------|-------------------------------------------|
| setborderpx     | int, e.g. `5`, `-5`     | N/A                                       |

The `setborderpx` function can be used to increase or decrease the border pixels during runtime.

A positive value increases the border size by that amount of pixels.

A negative value decreases the border size by that amount of pixels.

A value of 0 resets the border size back to the default.

![setborderpx.gif](features/functions/setborderpx/setborderpx.gif)

This works best if the [BarBorder](BarBorder) functionality is disabled.

There are no default keybindings for this function.

External commands:

```sh
$ duskc run_command setborderpx 5   # increase border size by 5 pixels
$ duskc run_command setborderpx -5  # decrease border size by 5 pixels
$ duskc run_command setborderpx 0   # reset border size back to default
```

Back to [Functions](Functions) > [Window](Window).
