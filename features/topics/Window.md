The Window topic is about client window features that relate to the X window itself and has nothing
to do with whether the window is [floating](Floating) or [tiled](Tiled).

For example closing windows or opening new ones has nothing to do with if and how the window is
arranged.

For more information on what a window is refer to the [Concepts](Concepts#window) page.

## Functions

Here is a list of functions relating to windows.

| Function  | Description  |
|-----------|--------------|
| [changeopacity](changeopacity) | Changes the opacity of a window during runtime |
| [killclient](killclient) | Kills the selected client on the current workspace |
| [killunsel](killunsel) | Kills all but the selected client on the current workspace |
| [riospawn](riospawn) | Draw the area where a window will spawn using a selection tool |
| [spawn](spawn) | Used to start new processes like dmenu or a new terminal |
| [setborderpx](setborderpx) | Changes the border size of clients during runtime |

## Functionality

Here is a list of functionality that is related to windows.

| Functionality  | Description  |
|----------------|--------------|
| [AllowNoModifierButtons](AllowNoModifierButtons) | Allow some window operations, like move and resize, to work without having to hold down a modifier key |
| [FocusedOnTop](FocusedOnTop) | Allows focused window to stay on top of other windows |
| [NoBorders](NoBorders) | Show no window border when only one client is shown |
| [SnapToWindows](SnapToWindows) | Allows a floating window to snap to other floating windows when moved |

## Flags

Here is a list of flags that related to windows.

| Flag   | Description   |
|--------|---------------|
| [Debug](Debug_(flag)) | Enables debug logging on a per client basis |
| [Urgent](Urgent) | Indicates that the client urgently needs attention |
| [Centered](Centered) | Indicates that the client, if floating, should be centered on the screen on launch |
| [Disallowed](Disallowed) | Indicates that the window is disallowed in the window manager and will be forcibly killed on launch |
| [Permanent](Permanent) | If a client is permanent, then the client can't be killed |
| [Hidden](Hidden) | Indicates that the client is hidden |
| [Sticky](Sticky) | Makes the client sticky |
| [OnlyModButtons](OnlyModButtons) | Restricts button keybindings to those that involve modifiers |
| [NoBorder](NoBorder) | Indicates that the client should not be drawn with a border around it |
| [NoFocusOnNetActive](NoFocusOnNetActive) | Disables the [FocusOnNetActive](FocusOnNetActive) functionality for the client |
| [NoWarp](NoWarp) | Disables the [Warp](Warp) functionality for the client |
| [SteamGame](SteamGame) | Indicates that this client is a Steam game |
| [Unmanaged](Unmanaged) | Indicates that the client is not to be managed by the window
| [Lower](Lower) | The window is to be placed below all other windows, only used in combinaton with `Unmanaged` |
| [Raise](Raise) | The window is to be placed above all other windows, only used in combinaton with `Unmanaged` |

---

Also see the [Floating](Floating) and [Tiled](Tiled) topics.

Back to [Features](Features).
