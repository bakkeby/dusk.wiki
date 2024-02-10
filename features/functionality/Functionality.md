The term `Functionality` in the context of the window manager refers to special features that can be
configured on and off globally.

One way to think of them are as optional features.

Functionalities can be chosen by uncommenting or commenting out options for the `functionality`
variable in [config.h](Configuration#functionality):

```c
/* See util.h for options */
static uint64_t functionality = 0
//	|AutoReduceNmaster // automatically reduce the number of master clients if one is closed
//	|SmartGaps // enables no gaps if there is only one visible window
//	|SmartGapsMonocle // enforces no (outer) gaps in monocle layout
	|Systray // enables systray
	|Swallow // allows terminals to swallow X applications started from the command line
	|SwallowFloating // means swallow floating windows by default
	|CenteredWindowName // center the window titles on the bar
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

| Functionality   | Description   | Topic          |
|-----------------|---------------|----------------|
| [AltWorkspaceIcons](AltWorkspaceIcons) | Show workspace names instead of icons | [Bar](Bar) |
| [BarActiveGroupBorderColor](BarActiveGroupBorderColor) | Use border color of the active window group for the bar | [Bar](Bar) |
| [BarMasterGroupBorderColor](BarMasterGroupBorderColor) | Use border color of the master window group for the bar | [Bar](Bar) |
| [BarBorder](BarBorder) | Draw a border around the bar | [Bar](Bar) |
| [BarPadding](BarPadding) | Enables bar padding (adds space between the monitor edge and bar) | [Bar](Bar) |
| [CenteredWindowName](CenteredWindowName) | Center the window name in the bar | [Bar](Bar) |
| [ColorEmoji](ColorEmoji) | Enables color emoji support (removes Xft workaround) | [Bar](Bar) |
| [FlexWinBorders](FlexWinBorders) | Use the SchemeFlex\* color schemes, falls back to SchemeTitle\* if disabled | [Bar](Bar) |
| [Status2DNoAlpha](Status2DNoAlpha) | Option to not use alpha when drawing status2d text | [Bar](Bar) |
| [Systray](Systray) | Enables a systray in the bar | [Bar](Bar) |
| [WinTitleIcons](WinTitleIcons) | Enables icons next to window titles in the bar | [Bar](Bar) |
| [WorkspaceLabels](WorkspaceLabels) | Adds the class of the primary client next to the workspace icon in the bar | [Bar](Bar) |
| [WorkspacePreview](WorkspacePreview) | Enables preview images to be shown when hovering workspace icons in the bar that has clients | [Bar](Bar) |
| [DecorationHints](DecorationHints) | Omit drawing the window border if the applications asks not to | [EWMH](EWMH) |
| [ResizeHints](ResizeHints) | Respect size hints also when windows are tiled | [EWMH](EWMH) |
| [FocusFollowMouse](FocusFollowMouse) | Focus reverts to window beneath the mouse cursor rather than the most recently focused window | [Focus](Focus) |
| [FocusOnClick](FocusOnClick) | Disables sloppy focus and requires mouse click to change focus between windows | [Focus](Focus) |
| [FocusOnNetActive](FocusOnNetActive) | Allow windows demanding attention to receive focus automatically | [Focus](Focus) |
| [RestrictFocusstackToMonitor](RestrictFocusstackToMonitor) | Option to restrict focusstack to only operate within the monitor | [Focus](Focus) |
| [Warp](Warp) | Warp cursor to currently focused window | [Focus](Focus) |
| [SmartGaps](SmartGaps) | Enables no or increased gaps when there is only one visible window | [Gaps](Gaps) |
| [SmartGapsMonocle](SmartGapsMonocle) | Enforces no gaps in monocle layout | [Gaps](Gaps) |
| [AutoReduceNmaster](AutoReduceNmaster) | Automatically reduce the number of master clients if one is closed | [Layout](Layout) |
| [CenterSizeHintsClients](CenterSizeHintsClients) | Center tiled clients subject to size hints within their tiled area | [Layout](Layout) |
| [SmartLayoutConvertion](SmartLayoutConvertion) | Automatically adjust layout based on monitor orientation when moving a workspace from one monitor to another | [Layout](Layout) |
| [SortScreens](SortScreens) | Monitors are numbered from left to right | [Monitor](Monitor) |
| [AutoHideScratchpads](AutoHideScratchpads) | Automatically hide open scratchpads when moving to another workspace | [Scratchpads](Scratchpads) |
| [RioDrawIncludeBorders](RioDrawIncludeBorders) | Indicates that the area drawn using slop includes the window borders | [Spawn](Spawn) |
| [RioDrawSpawnAsync](RioDrawSpawnAsync) | Spawn the application alongside rather than after drawing area using slop | [Spawn](Spawn) |
| [SpawnCwd](SpawnCwd) | Spawn applications in the currently selected client's working directory | [Spawn](Spawn) |
| [Swallow](Swallow) | Enables window swallowing | [Swallow](Swallow) |
| [SwallowFloating](SwallowFloating) | Allows floating windows to swallow by default | [Swallow](Swallow) |
| [AllowNoModifierButtons](AllowNoModifierButtons) | Allow some window operations, like move and resize, to work without having to hold down a modifier key | [Window](Window) |
| [FocusedOnTop](FocusedOnTop) | Allows focused window to stay on top of other windows | [Window](Window) |
| [NoBorders](NoBorders) | Show no window border when only one client is shown | [Window](Window) |
| [SnapToWindows](SnapToWindows) | Allows a floating window to snap to other floating windows when moved | [Window](Window) |
| [ViewOnWs](ViewOnWs) | Follow a window to the workspace it is being moved to | [Workspaces](Workspaces) |
| [GreedyMonitor](GreedyMonitor) | Disables swap of workspaces between monitors | [Workspaces](Workspaces) |
| [Xresources](Xresources) | Add support for changing colours via Xresources | [Xresources](Xresources) |
| [BanishMouseCursor](BanishMouseCursor) | Like xban, hides mouse cursor when using the keyboard | [System](System) |
| [BanishMouseCursorToCorner](BanishMouseCursorToCorner) | Like xbanish, hides mouse cursor when using the keyboard | [System](System) |
| [Debug](Debug) | Enables additional debug output | [System](System) |

Back to [Features](Features).
