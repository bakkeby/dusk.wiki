| Function     | Expected argument        |
|--------------|--------------------------|
| toggle       | String, e.g. "SmartGaps" |

The `toggle` function toggles [functionality](Functionality) which are special features that can be
turned on or off during runtime. If the functionality is enabled then it will be disabled, and vice
versa.

The argument is case sensitive and an unmatched string will simply be ignored.

External command:

```sh
$ duskc run_command disable Warp  # disables the Warp functionality
```

There are no default keybindings for this function.

Back to [Functions](Functions) > [Functionality](Functionality).