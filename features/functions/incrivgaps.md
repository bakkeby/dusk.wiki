| Function     | Expected argument |
|--------------|-------------------|
| incrivgaps   | E.g. `5` or `-5`  |

The `incrivgaps` function increments inner vertical gaps with the given value.
If the value is negative then inner vertical gaps are decremented.

Gaps will never be become less than 0.

There are no default keybindings for this function.

External commands:

```sh
$ duskc run_command incrivgaps 10  # increment inner vertical gaps by 10 pixels
$ duskc run_command incrivgaps -5  # decrement inner vertical gaps by 5 pixels
```

Back to [Functions](Functions) > [Gaps](Gaps).
