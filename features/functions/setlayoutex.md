| Function      | Expected argument   | Default keybinding   |
|---------------|---------------------|----------------------|
| setlayoutex   | int, e.g `0` or `5` | N/A                  |

`setlayoutex` is an external function that can be used to set a layout based on the index in the
layout array.

If the given index exceeds that of the number of layouts then it will wrap around and start from
the first layout.

External commands:

```sh
$ duskc run_command setlayoutex 3  # change to monocle layout
```

Also see:
   - [setlayout](setlayout)
   - [setlayoutsafe](setlayoutsafe)

Back to [Functions](Functions) > [Layout](Layout).
