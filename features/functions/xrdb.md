| Function     | Expected argument | Default keybinding |
|--------------|-------------------|--------------------|
| xrdb         | N/A               | N/A                |

The `xrdb` function reloads X resources allowing colours to be updated during runtime.

External commands:

```sh
$ duskc run_command xrdb  # reload X resources
```

Note that just changing the `~/.Xresources` file is normally not sufficient and the changes should
be updated in the X resources database first:

```sh
$ xrdb ~/.Xresources
```

Back to [Functions](Functions) > [Xresources](Xresources).