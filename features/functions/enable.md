| Function     | Expected argument        | Default keybinding |
|--------------|--------------------------|--------------------|
| enable       | String, e.g. "SmartGaps" | N/A                |

The `enable` function enables [functionality](Functionality) which are special features that can be
turned on or off during runtime.

The argument is case sensitive and an unmatched string will simply be ignored.

External command:

```sh
$ duskc run_command enable Warp  # enables the Warp functionality
```

Back to [Functions](Functions) > [Functionality](Functionality).