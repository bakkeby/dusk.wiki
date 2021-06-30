| Function        | Expected argument     | Default keybindings                          |
|-----------------|-----------------------|----------------------------------------------|
| focusmon        | `1` or `-1`           | `Super+Shift+comma` and `Super+Shift+period` |

The `focusmon` function changes which monitor has focus.

In a single monitor setup the function is redundant.

In a dual monitor setup the direction is irrelevant as the focus will wrap around.

In a 3+ monitor setup this may or may not work as you might expect.

In terms of arguments in principle a positive value is intended to move to the monitor on the right
and a negative argument is intended to move focus to the monitor on the left.

It is worth noting that this works based on the monitor *index*.

That is, if the current monitor index is 1 then:
   - a negative value (going left) will bring you to monitor index 0 and
   - a positive value (going right) will bring you to monitor index 2

It is also worth noting that when using a Xinerama setup the order in which the screens are returned
depends on a few things, but typically the monitor marked as being the primary will be returned
first ending up as monitor 0. This also means that any subsequent monitors will end up as monitor 1
and 2.

If the direction is *reversed* for you then flipping the + and - signs for the keybindings may help.

Alternatively you *should* be able to influence the order in which the monitors are returned by
Xinerama by making changes to the [xrandr](https://wiki.archlinux.org/title/xrandr) command that
sets up the screens.

Another options would be to enable the [SortScreens](SortScreens) functionality which sorts the
monitors left to right before assigning indexes. This has an impact on bar configuration and
workspace rules, however, as monitor 0 will be the leftmost monitor rather than the primary.

External command:

```sh
duskc run_command focusmon 1   # focus on the monitor to the right
duskc run_command focusmon -1  # focus on the monitor to the left
```

Back to [Functions](Functions) > [Focus](Focus).
