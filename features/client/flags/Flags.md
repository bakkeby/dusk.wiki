The term `Flag` in the context of this window manager refers to features that can be enabled on a
per window basis via client [rules](Client_Rules).

The idea of flags stems from the many patches for that introduce new rule options, often storing a
new value in the Client struct.

One example of this is the [swallow](https://dwm.suckless.org/patches/swallow/) patch which adds
two new int values of `isterminal` and `noswallow` both to the rules list and the Client struct.

Instead of having multiple boolean values (`iscentered`, `isfloating`, `isfakefullscreen`, etc.)
one could instead have a single unsigned long value that could hold up to 64 flags (one flag per
bit). That is exactly what flags do and this makes it easier to set up rules.

Example rule combining `Floating` and `SwitchWorkspace` flags:

```c
static const Rule clientrules[] = {
	...
	{ .class = "Gimp", .workspace = "5", .flags = Floating|SwitchWorkspace },
	...

```

Client flags can also be changed externally using the [toggleclientflag](toggleclientflag) function.

Below is the list of available flags:

| Flag   | Description   | Topic          |
|--------|---------------|----------------|
| [AttachMaster](AttachMaster) | Attach at the top of the master area | [Attach](Attach) |
| [AttachAbove](AttachAbove) | Attach the client before the currently selected client | [Attach](Attach) |
| [AttachBelow](AttachBelow) | Attach the client after the currently selected client | [Attach](Attach) |
| [AttachAside](AttachAside) | Attach at the top of the stack area | [Attach](Attach) |
| [AttachBottom](AttachBottom) | Attach at the bottom of the stack area | [Attach](Attach) |
| [CfgReqPosRelativeToMonitor](CfgReqPosRelativeToMonitor) | Treat x,y position of configure requests as being relative to the monitor | [EWMH](EWMH) |
| [Fixed](Fixed) | Used when client has a fixed size where width equals height, fixed clients are always floating | [EWMH](EWMH) |
| [IgnoreCfgReq](IgnoreCfgReq) | Ignore all configure requests coming from the client | [EWMH](EWMH) |
| [IgnoreCfgReqPos](IgnoreCfgReqPos) | Ignore the x,y position details of configure requests coming from the client | [EWMH](EWMH) |
| [IgnoreCfgReqSize](IgnoreCfgReqSize) | Ignore the size details of configure requests coming from the client | [EWMH](EWMH) |
| [IgnorePropTransientFor](IgnorePropTransientFor) | Ignore WM_TRANSIENT_FOR property notifications for buggy client windows (e.g. WebStorm) | [EWMH](EWMH) |
| [IgnoreSizeHints](IgnoreSizeHints) | Ignore size hints for clients (floating and tiled) | [EWMH](EWMH) |
| [IgnoreMinimumSizeHints](IgnoreMinimumSizeHints) | While respecting size hints in general ignore the minimum size restrictions to avoid overlapping windows | [EWMH](EWMH) |
| [IgnoreDecorationHints](IgnoreDecorationHints) | Ignore decoration hints for client | [EWMH](EWMH) |
| [RespectSizeHints](RespectSizeHints) | Respect size hints for this client when ResizeHints is globally disabled | [EWMH](EWMH) |
| [SkipTaskbar](SkipTaskbar) | Prevents the client window title from being shown in the bar | [EWMH](EWMH) |
| [AlwaysOnTop](AlwaysOnTop) | Client window is intended to always display on top (even above floating windows) | [Floating](Floating) |
| [Floating](Floating_(flag)) | The client is floating (i.e. not tiled) | [Floating](Floating) |
| [FullScreen](FullScreen_(flag)) | Indicates that the client is in fullscreen mode | [Fullscreen](Fullscreen) |
| [FakeFullScreen](FakeFullScreen) | Indicates that the client is in fake fullscreen mode | [Fullscreen](Fullscreen) |
| [ScratchpadStayOnMon](ScratchpadStayOnMon) | Prevents the scratchpad from being moved to the active monitor when toggled | [Scratchpads](Scratchpads) |
| [SemiScratchpad](SemiScratchpad) | A window that switches between being a normal window and a scratchpad window | [Scratchpads](Scratchpads) |
| [NoSwallow](NoSwallow) | Indicates that the client should never swallow a terminal window | [Swallow](Swallow) |
| [SwallowRetainSize](SwallowRetainSize) | Allow swallowed windows to retain their own size | [Swallow](Swallow) |
| [Terminal](Terminal) | Indicates that the client is a terminal, used by swallow | [Swallow](Swallow) |
| [RioDrawNoMatchPID](RioDrawNoMatchPID) | Do not match PID for this client when spawning via riospawn | [Spawn](Spawn) |
| [Debug](Debug_(flag)) | Enables debug logging on a per client basis | [Window](Window) |
| [Urgent](Urgent) | Indicates that the client urgently needs attention | [Window](Window) |
| [Centered](Centered) | Indicates that the client, if floating, should be centered on the screen on launch | [Window](Window) |
| [Disallowed](Disallowed) | Indicates that the window is disallowed in the window manager and will be forcibly killed on launch | [Window](Window) |
| [Permanent](Permanent) | If a client is permanent, then the client can not be killed | [Window](Window) |
| [Hidden](Hidden) | Indicates that the client is hidden | [Window](Window) |
| [Sticky](Sticky) | Makes the client sticky (placeholder, not implemented yet) | [Window](Window) |
| [OnlyModButtons](OnlyModButtons) | Restricts button keybindings to those that involve modifiers | [Window](Window) |
| [NoBorder](NoBorder) | Indicates that the client should not be drawn with a border around it | [Window](Window) |
| [NoFocusOnNetActive](NoFocusOnNetActive) | Disables the [FocusOnNetActive](FocusOnNetActive) functionality for the client | [Window](Window) |
| [NoWarp](NoWarp) | Disables the [Warp](Warp) functionality for the client | [Window](Window) |
| [SteamGame](SteamGame) | Indicates that this client is a Steam game | [Window](Window) |
| [Unmanaged](Unmanaged) | Indicates that the client is not to be managed by the window manager | [Window](Window) |
| [Lower](Lower) | The window is to be placed below all other windows, only used in combinaton with `Unmanaged` | [Window](Window) |
| [Raise](Raise) | The window is to be placed above all other windows, only used in combinaton with `Unmanaged` | [Window](Window) |
| [SwitchWorkspace](SwitchWorkspace) | Automatically moves you to the workspace of the newly opened application | [Workspaces](Workspaces) |
| [EnableWorkspace](EnableWorkspace) | Enables the workspace of the newly opened application in addition to your existing viewed workspaces | [Workspaces](Workspaces) |
| [RevertWorkspace](RevertWorkspace) | If SwitchWorkspace or EnableWorkspace, closing that window reverts the view back to what it was previously | [Workspaces](Workspaces) |

Internal flags are flags that are set by the window manager when certain actions are performed.

These are generally not intended to be manually set via client rules or otherwise.

| Internal flags   | Description   | Topic          |
|------------------|---------------|----------------|
| [NeedResize](NeedResize) | Internal flag indicating that the client needs to be resized later | [EWMH](EWMH) |
| [Transient](Transient) | Whether the client has the transient for hint | [EWMH](EWMH) |
| [RefreshSizeHints](RefreshSizeHints) | Internal flag used to indicate that the size hints for the window should be updated | [EWMH](EWMH)
| [MoveResize](MoveResize) | Used internally to indicate that the client is being moved or resized | [Floating](Floating) |
| [MovePlace](MovePlace) | Used internally to indicate that the client is being moved within stack | [Floating](Floating) |
| [NeverFocus](NeverFocus) | Indicates that the client should never receive focus | [Focus](Focus) |
| [Locked](Locked) | Used by setfullscreen, prevents state change | [Fullscreen](Fullscreen) |
| [RestoreFakeFullScreen](RestoreFakeFullScreen) | Internal flag that indicates that fake fullscreen should be restored when exiting actual fullscreen | [Fullscreen](Fullscreen) |
| [Marked](Marked) | Indicates that the client has been marked for group action | [Marking](Marking) |
| [Invisible](Invisible) | By default all clients are visible, used by scratchpads to hide clients | [Scratchpads](Scratchpads) |
| [Ruled](Ruled) | Indicates whether client was subject to client rules (used internally to determine default behaviour) | [System](System) |

Back to [Features](Features).
