The term `Functionality` in the context of dusk and dawn refers to special features that can be
configured on and off globally.

One way to think of them are as optional features.

Functionalities can be chosen by uncommenting or commenting out options for the `functionality`
variable in config.h:

```c
/* See util.h for options */
static unsigned long functionality = 0
//	|AutoReduceNmaster // automatically reduce the number of master clients if one is closed
//	|SmartGaps // enables no gaps if there is only one visible window
//	|SmartGapsMonocle // enforces no (outer) gaps in monocle layout
	|Systray // enables systray
	|Swallow // allows terminals to swallow X applications started from the command line
	|SwallowFloating // means swallow floating windows by default
	|CenteredWindowName
	...
```

Most, but not all, functionalites can be [enabled](enable), [disabled](disable) or [toggled](toggle)
during runtime using the dusk client:

```perl
$ duskc run_command enable SmartGaps  # enables functionality
$ duskc run_command toggle SmartGaps  # toggles functionality on or off
$ duskc run_command disable SmartGaps  # disables functionality
```

Here is the list of options:

| Functionality   | Description   |
|-----------------|---------------|
| [SmartGaps](SmartGaps) | Enables no or increased gaps when there is only one visible window |
| [SmartGapsMonocle](SmartGapsMonocle) | Enforces no gaps in monocle layout |
| [Swallow](Swallow) | Enables window swallowing |
| [SwallowFloating](SwallowFloating) | Swallow floating windows by default |
| [CenteredWindowName](CenteredWindowName) | Center the window name in the bar |
| [BarActiveGroupBorderColor](BarActiveGroupBorderColor) | Use border color of the active window group for the bar |
| [SpawnCwd](SpawnCwd) | Spawn applications in the currently selected client's working directory |
| [ColorEmoji](ColorEmoji) | Enables color emoji support (removes Xft workaround) |
| [Status2DNoAlpha](Status2DNoAlpha) | Option to not use alpha when drawing status2d text |
| [Systray](Systray) | Enables a systray in the bar |
| [BarBorder](BarBorder) | Draw a border around the bar |
| [NoBorders](NoBorders) | Show no window border when only one client is shown |
| [Warp](Warp) | Warp cursor to currently focused window |
| [FocusedOnTop](FocusedOnTop) | Allows focused window to stay on top of other windows |
| [DecorationHints](DecorationHints) | Omit drawing the window border if the applications asks not to |
| [FocusOnNetActive](FocusOnNetActive) | Allow windows demanding attention to receive focus automatically |
| [AllowNoModifierButtons](AllowNoModifierButtons) | Allow some window operations, like move and resize, to work without having to hold down a modifier key |
| [CenterSizeHintsClients](CenterSizeHintsClients) | Center tiled clients subject to size hints within their tiled area |
| [ResizeHints](ResizeHints) | Rspect size hints also when windows are tiled |
| [SortScreens](SortScreens) | Monitors are numbered from left to right |
| [ViewOnWs](ViewOnWs) | Follow a window to the workspace it is being moved to |
| [Xresources](Xresources) | Add support for changing colours via Xresources |
| [Debug](Debug) | Enables additional debug output |
| [AltWorkspaceIcons](AltWorkspaceIcons) | Show workspace names instead of icons |
| [GreedyMonitor](GreedyMonitor) | Disables swap of workspaces between monitors |
| [SmartLayoutConvertion](SmartLayoutConvertion) | Automatically adjust layout based on monitor orientation when moving a workspace from one monitor to another |
| [AutoHideScratchpads](AutoHideScratchpads) | Automatically hide open scratchpads when moving to another workspace |
| [RioDrawIncludeBorders](RioDrawIncludeBorders) | Indicates that the area drawn using slop includes the window borders |
| [RioDrawSpawnAsync](RioDrawSpawnAsync) | Spawn the application alongside rather than after drawing area using slop |
| [BarPadding](BarPadding) | Enables bar padding (adds space between the monitor edge and bar) |
| [RestrictFocusstackToMonitor](RestrictFocusstackToMonitor) | Option to restrict focusstack to only operate within the monitor |
| [AutoReduceNmaster](AutoReduceNmaster) | Automatically reduce the number of master clients if one is closed |

Back to [Features](Features).
