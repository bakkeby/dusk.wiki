The WinTitle Floating module shows window titles for floating windows in the bar.

By default window titles for floating windows show up on a secondary bar at the bottom of the
screen.

![wintitle_floating.jpg](features/topics/bar/modules/wintitle_floating.jpg)

## Configuration

The module is controlled by this entry in the `barrules` array in
[config.h](Configuration#barrules).

```c
{ -1, 1, 0, 0, 0, 0, BAR_ALIGN_LEFT, size_wintitle_floating, draw_wintitle_floating, click_wintitle_floating, "wintitle_floating" },
```

The above can be removed if not required. Refer to the [Bar Rules](Bar_Rules) page for general
information on rules configuration.

### Clicks

Refer to the clicks section of the [FlexWinTitle](FlexWinTitle_Module#clicks) module.

### Weights

Floating windows can also be shown in the top bar along with other (tiled) windows by setting the
[weight](Configuration#flexwintitle-weights) of floating windows to a positive value.

```c
static int flexwintitle_floatweight = 0;  // floating window title weight, set to 0 to not show floating windows
```

Also refer to the weights section of the [FlexWinTitle](FlexWinTitle_Module#weights) module.

### Indicators

The indicator for floating windows can be controlled by the `floatindicatortype` setting in
[config.h](Configuration#indicator-types)

```c
static int floatindicatortype = INDICATOR_TOP_LEFT_LARGER_SQUARE;
```

Refer to the [Bar Indicators](Bar_Indicators) page for options.

### Colours

The module piggy-backs on the [FlexWinTitle](FlexWinTitle_Module) module hence it uses the Flex
colour schemes for floating windows.

| Colour Scheme          | Description                                                             |
|------------------------|-------------------------------------------------------------------------|
| SchemeFlexActFloat     | Floating window is on the active workspace area                         |
| SchemeFlexInaFloat     | Floating window is on an inactive workspace area                        |
| SchemeFlexSelFloat     | The floating window is selected                                         |


TODO fix the above ^^^^

Also refer to the [Xresources](Xresources) page.

---

Back to [Bar](Bar) > [Bar Modules](Bar_Modules).
