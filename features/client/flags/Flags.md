Client flags define the behaviour of certain windows and can be set via client [rules](Client_Rules).

The idea of flags stems from the many patches for that introduce new rule options, often storing a
new value in the Client struct.

One example of this is the [swallow](https://dwm.suckless.org/patches/swallow/) patch which adds
two new int values of `isterminal` and `noswallow` both to the rules list and the Client struct.

Instead of having multiple boolean values (`iscentered`, `isfloating`, `isfakefullscreen`, etc.)
one could instead have a single unsigned long value that could hold up to 64 flags (one flag per
bit). This makes it both easier to maintain and to set up rules.

Example rule combining Floating and SwitchWorkspace flags:

```c
static const Rule clientrules[] = {
	...
	RULE(.class = "Gimp", .workspace = "5", .flags = Floating|SwitchWorkspace)
	...

```

Client flags can also be changed externally via the dusk client, e.g. here toggling the Floating
flag for the currently selected client:

```bash
$ duskc run_command toggleflag Floating

```

Below is a list of flags used by dusk:

| Flag   | Description   |
|--------|---------------|
| [AlwaysOnTop](AlwaysOnTop) | client window is intended to always display on top (even above floating windows) |
| [Fixed](Fixed) | used when client has a fixed size where width equals height, fixed clients are always floating |
| [Floating](Floating) | the client is floating (i.e. not tiled) |
| Urgent | indicates that the client urgently needs attention |
| [FullScreen](FullScreen) | indicates that the client is in fullscreen mode |
| [FakeFullScreen](FakeFullScreen) | indicates that the client is in fake fullscreen mode |
| [Centered](Centered) | indicates that the client, if floating, should be centered on the screen on launch |
| Permanent | if a client is permanent, then the client can't be killed |
| Hidden | indicates that the client is hidden |
| Sticky | makes the client sticky (currently unused) |
| [Terminal](Terminal) | indicates that the client is a terminal, used by swallow |
| [NoSwallow](NoSwallow) | indicates that the client should never be swallowed if launched by a terminal |
| OnlyModButtons | if enabled, allows buttons without modifiers to be used |
| [AttachMaster](AttachMaster) | attach at the top of the master area |
| [AttachAbove](AttachAbove)| attach the client before the currently selected client |
| [AttachBelow](AttachBelow)| attach the client after the currently selected client |
| [AttachAside](AttachAside)| attach at the top of the stack area |
| [AttachBottom](AttachBottom) | attach at the bottom of the stack area |
| SwitchWorkspace | automatically moves you to the workspace of the newly opened application |
| EnableWorkspace | enables the workspace of the newly opened application in addition to your existing viewed workspaces |
| RevertWorkspace | if SwitchWorkspace or EnableWorkspace, closing that window reverts the view back to what it was previously |
| IgnoreCfgReq | ignore all configure requests coming from the client |
| IgnoreCfgReqPos | ignore the x,y position details of configure requests coming from the client |
| IgnoreCfgReqSize | ignore the size details of configure requests coming from the client |
| IgnorePropTransientFor | ignore WM_TRANSIENT_FOR property notifications for buggy client windows (e.g. WebStorm) |
| IgnoreSizeHints | ignore size hints for clients (floating and tiled), see floatpos |
| IgnoreMinimumSizeHints | while respecting size hints in general ignore the minimum size restrictions to avoid overlapping windows |
| IgnoreDecorationHints | ignore decoration hints for client |
| RespectSizeHints | respect size hints for this client when ResizeHints is globally disabled |
| RioDrawNoMatchPID | do not match PID for this client when spawning via riospawn |
| NoBorder | indicates that the client should not be drawn with a border around it |
| SteamGame | indicates that this client is a Steam game |

| Internal flags   | Description   |
|------------------|---------------|
| Invisible | by default all clients are visible, used by scratchpads to hide clients |
| MoveResize | used internally to indicate that the client is being moved or resized |
| MovePlace | used internally to indicate that the client is being moved within stack |
| NeedResize | internal flag indicating that the client needs to be resized later |
| Ruled | indicates whether client was subject to client rules (used internally to determine default behaviour) |
| Marked | indicates that the client has been marked for group action |
| [NeverFocus](NeverFocus) | indicates that the client should never receive focus |
| Unmanaged | indicates that the client is not to be managed by the window manager |
| Locked | used by setfullscreen, prevents state change |
| [RestoreFakeFullScreen](RestoreFakeFullScreen) | internal flag that indicates that fake fullscreen should be restored when exiting actual fullscreen |
| [Transient](Transient) | whether the client has the transient for hint |
