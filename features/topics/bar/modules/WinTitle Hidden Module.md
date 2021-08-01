The WinTitle Hidden module shows window titles for hidden windows in the bar.

By default window titles for hidden windows show up on a secondary bar at the bottom of the
screen.

![wintitle_hidden](features/topics/bar/modules/wintitle_hidden.jpg)

## Configuration

The module is controled by this entry in the `barrules` array in [config.h](Configuration#barrules).

```c
{ -1, 1, 0, 0, 0, 0, BAR_ALIGN_RIGHT_RIGHT, size_wintitle_hidden, draw_wintitle_hidden, click_wintitle_hidden, "wintitle_hidden" },
```

The above can be removed if not required. Refer to the [Bar Rules](Bar_Rules) page for general
information on rules configuration.

Hidden windows can also be shown in the top bar along with other (tiled) windows by setting the
[weight](Configuration#flexwintitle-weights) of hidden windows to a positive value.

```c
static int flexwintitle_hiddenweight = 0;  // hidden window title weight, set to 0 to not show hidden windows
```

There are no separate indicators for hidden clients. The indicator used will depend on other states
such as whether the client is tiled or floating.

---

Back to [Bar](Bar) > [Bar Modules](Bar_Modules).
