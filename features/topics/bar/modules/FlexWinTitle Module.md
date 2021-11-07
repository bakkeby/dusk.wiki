The FlexWinTitle module shows window titles in the bar grouped by the area the window belongs to.

The groups include master, stack, secondary stack, floating and hidden. More so the groups are
arranged to reflect the layout used, e.g. for a centered master layout the secondary stack would
be listed first, the master client(s) next, and stack clients last.

![flexwintitle_centeredmaster.jpg](features/topics/bar/modules/flexwintitle_centeredmaster.jpg)

## Configuration

The module is controlled by this entry in the `barrules` array in
[config.h](Configuration#barrules).

```c
{ -1, 0, 0, 5, 0, 0, BAR_ALIGN_NONE, size_flexwintitle, draw_flexwintitle, click_flexwintitle, "flexwintitle" },
```

Refer to the [Bar Rules](Bar_Rules) page for general information on rules configuration.

### Clicks

Clicks on the workspace module will result in a `ClkWinTitle` click type that can be filtered
on in the button bindings.

Example bindings as per the default configuration:

```c
{ ClkWinTitle, ..., focuswin,       {0} }, // focus on the given client
{ ClkWinTitle, ..., showhideclient, {0} }, // hide the currently selected client (or show if hidden)
{ ClkWinTitle, ..., zoom,           {0} }, // moves the currently focused window to/from the master area (for tiled layouts)
```

When the argument for the button bindings is `{0}` then the bar module will set the argument based
on which of the window titles the user clicked on. If the argument is explicitly set then that
argument takes precedence.

This means that functions handling clicks on the window title module must be able to handle client
references.

Also see the [Button Bindings](Button_Bindings) page.

### Weights

The size of window titles relative to other window titles are determined by the weight of the group
a window belongs to.

The weights are determined by the flexwintitle settings defined in
[config.h](Configuration#flexwintitle-weights):

```c
static int flexwintitle_masterweight = 15; // master weight compared to hidden and floating window titles
static int flexwintitle_stackweight  = 4;  // stack weight compared to hidden and floating window titles
static int flexwintitle_hiddenweight = 0;  // hidden window title weight
static int flexwintitle_floatweight  = 0;  // floating window title weight, set to 0 to not show floating windows
```

As per the default configuration window titles for clients in the master area are nearly four times
wider than window titles for clients in the stack area(s).

If the weight is `0`, as in the case for hidden and floating windows, then the window titles are not
drawn by the module. If the weight for floating windows were to be set to `1` for example, then
the size of such a window title would be a quarter of stack window titles and one fifteenth of
master window titles.

If all weights have the same value then the space is divided evenly between all drawn window titles.

Refer to the [WinTitle Floating](WinTitle_Floating_Module) module and
the [WinTitle Hidden](WinTitle_Hidden_Module) module for alternative display options for window
titles of hidden and floating clients.

### Separators

The size of the separator between window titles is determined by the `flexwintitle_separator`
setting in config.h.

```c
static int flexwintitle_separator = borderpx; // width of client separator
```

By default this is set to the same value as the border pixel size to match the size of the bar
border.

The colour of the separator will be the same as that of the [bar border](BarBorder) which by
default will be the same as that of the master area which again depends on the layout.

If the [BarActiveGroupBorderColor](BarActiveGroupBorderColor) functionality is enabled then the
colour of the bar separator will be the same as that of the currently active area, which means that
the colour may change when focus moves between master and stack areas.

If the [BarMasterGroupBorderColor](BarMasterGroupBorderColor) functionality is enabled then the
colour of the bar separator will be the same as the master group of the current layout.

If both functionalities are disabled then the bar separator colour will be that of the
`SchemeTitleNorm` colour scheme.

### Indicators

The indicator for floating windows can be controlled by the `tiledindicatortype` and
`floatindicatortype` settings in [config.h](Configuration#indicator-types):

```c
static int fakefsindicatortype = INDICATOR_PLUS;
static int floatfakefsindicatortype = INDICATOR_PLUS_AND_LARGER_SQUARE;
static int floatindicatortype = INDICATOR_TOP_LEFT_LARGER_SQUARE;
static int tiledindicatortype = INDICATOR_NONE;
```

By default tiled window titles have no special indicators.

The `fakefsindicatortype` and `floatfakefsindicatortype` settings are specifically for windows where
[fake fullscreen](FakeFullScreen) has been enabled.

Refer to the [Bar Indicators](Bar_Indicators) page for options.

### Alignment

Window titles are centered within their allocated space when the
[CenteredWindowName](CenteredWindowName) functionality is enabled and they will be left aligned
if the functionality is disabled.

### Icons

An window icon will be shown on the left of the window title if the application provides one.

The display of icons can be enabled via the [WinTitleIcons](WinTitleIcons) functionality.

The size of the icon is determined by the `iconsize` variable in
[config.h](Configuration#icon-size).

```c
static const int iconsize    = 16;  /* icon size */
static const int iconspacing = 5;   /* space between icon and title */
```

The spacing between the icon and the window title is determined by the `iconspacing` variable.

### Colours

The FlexWinTitle module utilises many colour schemes, three for each of the different arrangement
options provided by the flextile-deluxe layout.

| Colour Scheme                            | Description                                                             |
|------------------------------------------|-------------------------------------------------------------------------|
| [SchemeFlexActTTB](SchemeFlexActTTB)     | Top to bottom (active)                                                  |
| [SchemeFlexInaTTB](SchemeFlexInaTTB)     | Top to bottom (inactive)                                                |
| [SchemeFlexSelTTB](SchemeFlexSelTTB)     | Top to bottom (selected)                                                |
| [SchemeFlexActLTR](SchemeFlexActLTR)     | Left to right (active)                                                  |
| [SchemeFlexInaLTR](SchemeFlexInaLTR)     | Left to right (inactive)                                                |
| [SchemeFlexSelLTR](SchemeFlexSelLTR)     | Left to right (selected)                                                |
| [SchemeFlexActMONO](SchemeFlexActMONO)   | Monocle (active)                                                        |
| [SchemeFlexInaMONO](SchemeFlexInaMONO)   | Monocle (inactive)                                                      |
| [SchemeFlexSelMONO](SchemeFlexSelMONO)   | Monocle (selected)                                                      |
| [SchemeFlexActGRID](SchemeFlexActGRID)   | Grid (active)                                                           |
| [SchemeFlexInaGRID](SchemeFlexInaGRID)   | Grid (inactive)                                                         |
| [SchemeFlexSelGRID](SchemeFlexSelGRID)   | Grid (selected)                                                         |
| [SchemeFlexActGRIDC](SchemeFlexActGRIDC) | Grid (cfacts) (active)                                                  |
| [SchemeFlexInaGRIDC](SchemeFlexInaGRIDC) | Grid (cfacts) (inactive)                                                |
| [SchemeFlexSelGRIDC](SchemeFlexSelGRIDC) | Grid (cfacts) (selected)                                                |
| [SchemeFlexActGRD1](SchemeFlexActGRD1)   | Grid Alternative 1 (active)                                             |
| [SchemeFlexInaGRD1](SchemeFlexInaGRD1)   | Grid Alternative 1 (inactive)                                           |
| [SchemeFlexSelGRD1](SchemeFlexSelGRD1)   | Grid Alternative 1 (selected)                                           |
| [SchemeFlexActGRD2](SchemeFlexActGRD2)   | Grid Alternative 2 (active)                                             |
| [SchemeFlexInaGRD2](SchemeFlexInaGRD2)   | Grid Alternative 2 (inactive)                                           |
| [SchemeFlexSelGRD2](SchemeFlexSelGRD2)   | Grid Alternative 2 (selected)                                           |
| [SchemeFlexActGRDM](SchemeFlexActGRDM)   | Gridmode (active)                                                       |
| [SchemeFlexInaGRDM](SchemeFlexInaGRDM)   | Gridmode (inactive)                                                     |
| [SchemeFlexSelGRDM](SchemeFlexSelGRDM)   | Gridmode (selected)                                                     |
| [SchemeFlexActHGRD](SchemeFlexActHGRD)   | Horizontal Grid (active)                                                |
| [SchemeFlexInaHGRD](SchemeFlexInaHGRD)   | Horizontal Grid (inactive)                                              |
| [SchemeFlexSelHGRD](SchemeFlexSelHGRD)   | Horizontal Grid (selected)                                              |
| [SchemeFlexActDWDL](SchemeFlexActDWDL)   | Fibonacci Dwindle (active)                                              |
| [SchemeFlexInaDWDL](SchemeFlexInaDWDL)   | Fibonacci Dwindle (inactive)                                            |
| [SchemeFlexSelDWDL](SchemeFlexSelDWDL)   | Fibonacci Dwindle (selected)                                            |
| [SchemeFlexActDWDLC](SchemeFlexActDWDLC) | Fibonacci Dwindle (cfacts) (active)                                     |
| [SchemeFlexInaDWDLC](SchemeFlexInaDWDLC) | Fibonacci Dwindle (cfacts) (inactive)                                   |
| [SchemeFlexSelDWDLC](SchemeFlexSelDWDLC) | Fibonacci Dwindle (cfacts) (selected)                                   |
| [SchemeFlexActSPRL](SchemeFlexActSPRL)   | Fibonacci Spiral (active)                                               |
| [SchemeFlexInaSPRL](SchemeFlexInaSPRL)   | Fibonacci Spiral (inactive)                                             |
| [SchemeFlexSelSPRL](SchemeFlexSelSPRL)   | Fibonacci Spiral (selected)                                             |
| [SchemeFlexActSPRLC](SchemeFlexActSPRLC) | Fibonacci Spiral (cfacts) (active)                                      |
| [SchemeFlexInaSPRLC](SchemeFlexInaSPRLC) | Fibonacci Spiral (cfacts) (inactive)                                    |
| [SchemeFlexSelSPRLC](SchemeFlexSelSPRLC) | Fibonacci Spiral (cfacts) (selected)                                    |
| [SchemeFlexActTTMI](SchemeFlexActTTMI)   | Tatami (active)                                                         |
| [SchemeFlexInaTTMI](SchemeFlexInaTTMI)   | Tatami (inactive)                                                       |
| [SchemeFlexSelTTMI](SchemeFlexSelTTMI)   | Tatami (selected)                                                       |
| [SchemeFlexActTTMIC](SchemeFlexActTTMIC) | Tatami (cfacts) (active)                                                |
| [SchemeFlexInaTTMIC](SchemeFlexInaTTMIC) | Tatami (cfacts) (inactive)                                              |
| [SchemeFlexSelTTMIC](SchemeFlexSelTTMIC) | Tatami (cfacts) (selected)                                              |
| [SchemeFlexActFloat](SchemeFlexActFloat) | Floating window (active)                                                |
| [SchemeFlexInaFloat](SchemeFlexInaFloat) | Floating window (inactive)                                              |
| [SchemeFlexSelFloat](SchemeFlexSelFloat) | Floating window (selected)                                              |

Which colour schemes are used depends on whether the currently focused client is in the given area
or not. For example let's say that a master and stack layout is used where clients in the master
area are arranged left to right and clients in the stack area are arranged top to bottom.

Now let's say that the third client in the stack area is the selected client, this means that:
   - the `SchemeFlexSelTTB` colour scheme is used for the selected client and
   - the `SchemeFlexActTTB` colour scheme is used for the other clients in the stack area because
     the stack area is active and
   - the `SchemeFlexInaLTR` colour scheme is used for clients in the master area because the master
     area is not active

If the focus then changes to the first client in the master area we have that:
   - the `SchemeFlexSelLTR` colour scheme is used for the first client in the master area and
   - the `SchemeFlexActLTR` colour scheme is used for the other clients in the master area (if any)
     because the master area is active and
   - the `SchemeFlexInaTTB` colour scheme is used for all clients in the stack area because the
     area is not active

The colour schemes used for the window titles are also the same colour schemes that are used for
the the window borders. By default the background colour for these schemes are used for the border
colour as well, hence border colours are not defined separately in the configuration file.

Also refer to the [Xresources](Xresources) page.

---

Back to [Bar](Bar) > [Bar Modules](Bar_Modules).
