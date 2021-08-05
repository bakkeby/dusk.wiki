The WinTitle Hidden module shows window titles for hidden windows in the bar.

By default window titles for hidden windows show up on a secondary bar at the bottom of the
screen.

![wintitle_hidden.jpg](features/topics/bar/modules/wintitle_hidden.jpg)

## Configuration

The module is controlled by this entry in the `barrules` array in
[config.h](Configuration#barrules).

```c
{ -1, 1, 0, 0, 0, 0, BAR_ALIGN_RIGHT_RIGHT, size_wintitle_hidden, draw_wintitle_hidden, click_wintitle_hidden, "wintitle_hidden" },
```

The above can be removed if not required. Refer to the [Bar Rules](Bar_Rules) page for general
information on rules configuration.

### Clicks

Refer to the clicks section of the [FlexWinTitle](FlexWinTitle_Module#clicks) module.

### Weights

Hidden windows can also be shown in the top bar along with other (tiled) windows by setting the
[weight](Configuration#flexwintitle-weights) of hidden windows to a positive value.

```c
static int flexwintitle_hiddenweight = 0;  // hidden window title weight, set to 0 to not show hidden windows
```

Also refer to the weights section of the [FlexWinTitle](FlexWinTitle_Module#weights) module.

### Indicators

There are no separate indicators for hidden clients. The indicator used will depend on other states
such as whether the client is tiled or floating.

### Colours

The module piggy-backs on the [FlexWinTitle](FlexWinTitle_Module) module hence it uses the Flex
colour schemes for floating windows.

| Colour Scheme          | Description                                                             |
|------------------------|-------------------------------------------------------------------------|
| SchemeHidNorm          | The window is hidden                                                    |
| SchemeHidSel           | The window is hidden, but selected                                      |

The `SchemeHidSel` scheme is a special case to highlight clients that are hidden but are still
selected using keyboard shortcuts. Refer to the [focusstack](focusstack) function for more on this.

Also refer to the [Xresources](Xresources) page.

---

Back to [Bar](Bar) > [Bar Modules](Bar_Modules).
