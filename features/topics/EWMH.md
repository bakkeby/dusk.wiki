Extended Window Manager Hints (EWMH) is a standard for the X window system with regards to
communication between window managers and application windows.

The standard formulate protocols where an application can give hints as to how it wishes to be
presented to the user or ask the window manager to take certain actions such as going into
fullscreen. The window manager can grant, deny or ignore such requests.

The communication takes place via X properties as well as client messages.

It is important to note that these protocols are specifically designed around the needs of
*desktop* environments and do not always translate well for how workspaces are managed in tiling
window managers.

Properties for X windows as well as the root window can be inspected using the `xprop` command on
the terminal.

EWMH is what allows external tools such as [xdo](https://github.com/baskerville/xdo) and
[xdotool](https://github.com/jordansissel/xdotool) to manipulate X windows.

The dusk window manager has partial EWMH support which is outlined below.

## WM\_DELETE\_WINDOW

This a property that is sent as an event by the window manager (in the [killclient](killclient)
function) to a window telling it to cease and desist.

## WM\_TAKE\_FOCUS

This a property that is sent as an event by the window manager (in the [focus](focus)
function) to a window telling it to take focus.

## WM\_PROTOCOLS

The WM_PROTOCOLS property (atom) of a window contains a list of atoms each identifying a
communication protocol between the client and the window manager that the client is willing to
participate in.

This is read by the window manager in relation to sending events to the window when the
WM\_DELETE\_WINDOW or WM\_TAKE\_FOCUS properties are sent.

```c
WM_PROTOCOLS(ATOM): protocols  WM_DELETE_WINDOW, _NET_WM_PING
```

## WM\_STATE

The window manager will place a WM_STATE property (of type WM_STATE) on each top-level client
window that is not in the Withdrawn state. This is used in the internal `setclientstate` function
which is used to set the three window states of `NormalState`, `IconicState` and `WithdrawnState`
depending on context.

```c
WM_STATE(WM_STATE):
```

## WM\_WINDOW\_ROLE

This is a property that indicates what role a window has and this is usually used to be able to
differentiate between an applications primary window and other windows that has their own purpose.

A window could have a role of "browser", "pop-up", "GtkFileChooserDialog" naming a few.

This is used as a filter for [client rules](Client_Rules) and is often used to make some windows
belonging to an application floating and others not.

```c
WM_WINDOW_ROLE(STRING) = "browser"
```

## WM\_CHANGE\_STATE

This atom is sent as a client message asking for the state of the window to be changed.

The window manager will allow the window to go into the following states:
* **NormalState** - the expected state for most windows
* **IconicState** - state when windows are minimized or hidden
* **WithdrawnState** - the window is withdrawn (inactive)

There is no special handling in the window manager for windows that are in the withdrawn state.

If an application requests that a window is to go into IconicState when it is already in that state
then the window will go back to NormalState. As such it acts as a toggle. This feature may be
changed or removed in the future.

## STEAM\_GAME

This bespoke atom is a property that the Steam client sets for Steam games and it holds a value that
refers to the steam application ID.

This property is used internally in the window manager as part of [client rules](Client_Rules) to
determine whether a window is a Steam game or not. The reason for this is that the Steam client may
set both the title and the class hint of the window to be the name of the game, which makes it
impossible to add client rules that apply to all Steam games collectively.

If the new window is found to have the STEAM\_GAME atom, but the class hint of the window does not
start with "steam_app_", then the client rule matching will treat the class hint of the window to be
"steam_app_" instead of what the class hint actually is.

This allows for the corresponding client rule to match steam game windows.

```c
{ .class = "steam_app_", .flags = SteamGame|IgnoreCfgReqPos|Floating|Centered },
```

Also refer to the [SteamGame](SteamGame) flag set above which is used to work around some issues
concerning Steam games.

## \_NET\_ACTIVE\_WINDOW

This atom property is set on the root window with the reference to the window receiving focus.

The property is removed from the root window when a window is unfocused.

```c
_NET_ACTIVE_WINDOW(WINDOW): window id # 0xb200002
```

When the atom is received via a client message then:
* if the client window is [hidden](Hidden) then it will be shown
* if the [FocusOnNetActive](FocusOnNetActive) functionality is enabled and the client do not
  explicitly have the [NoFocusOnNetActive](NoFocusOnNetActive) flags set then the client will
  receive focus, more so if the client is on a workspace that is not currently shown then the
  view will change to the client's workspace
* otherwise the client will be marked as [urgent](Urgent) which will result the workspace icon and
  the window border to change colour scheme


## \_NET\_CLIENT\_LIST

This is a property of type XA_WINDOW that is set on the root window and contains a list of the
window IDs for the windows that the window manager is currently managing.

Some programs relies on this information to know which other windows are present.

```c
_NET_CLIENT_LIST(WINDOW): window id # 0x4000002, 0x800002, 0x5c00002
```

## \_NET\_CLIENT\_LIST\_STACKING

This is for all intensive purposes the exact same as \_NET\_CLIENT\_LIST just that the ordering
is intended to match that of the current stacking order of said windows.

The window manager does not actively maintain the ordering in this list hence the stacking order
listed here is not exact. The list is refreshed whenever a client window is closed.

The reason for including this property is that some applications reads solely from this instead of
\_NET\_CLIENT\_LIST and as such it is required to offer better support for such applications.
A practical example was the Zoom video conferencing application which was found to rely on the
\_NET\_CLIENT\_LIST\_STACKING property for application sharing.

```c
_NET_CLIENT_LIST_STACKING(WINDOW): window id # 0x800002, 0x4000002, 0x5c00002
```

## \_NET\_CLOSE\_WINDOW

If this atom is received via a client message then the [killclient](killclient) function will be
triggered for the window the message was for.

This is what allows the \[X\] button in GTK applications to close the window.

## \_NET\_CURRENT\_DESKTOP

This is a property that is set on the root window indicating which workspace is currently active.

```c
_NET_CURRENT_DESKTOP(CARDINAL) = 6
```

If this atom is received via a client message for the *root* window then the view will change to the
workspace the message refers to.

## \_NET\_DESKTOP\_NAMES

This is a property that is set on the root window and contains the workspace icons for all the
available workspaces.

```c
_NET_DESKTOP_NAMES(UTF8_STRING) = "𝟣", "𝟤", "𝟥", "𝟦", "𝟧", "𝟨", "𝟩", "𝟪", "𝟫"
```

## \_NET\_DESKTOP\_VIEWPORT

This is a property that is set on the root window which contains the current viewport.

```c
_NET_DESKTOP_VIEWPORT(CARDINAL) = 1080, 305, 0, 0
```

The viewport consists of the x and y coordinates for each monitor in the X space. This exists
because some window managers change their viewport when they change workspaces, or more precisely,
their virtual desktops. As such each virtual desktop would have their own area in the X space and
the viewport would change depending on which desktop the user is currently viewing.

This window manager does not change viewport when changing workspaces, instead client windows are
moved into and out of view as needed.

The property is there as some programs may depend on it.

## \_NET\_NUMBER\_OF\_DESKTOPS

This is a property that is set on the root window which contains the number of workspaces.

```c
_NET_NUMBER_OF_DESKTOPS(CARDINAL) = 9
```

The number of workspaces can not be changed during runtime.

## \_NET\_SUPPORTED

This is a property that is set on the root window which advertises the EWMH atoms that the window
manager supports.

```c
_NET_SUPPORTED(ATOM) = _NET_ACTIVE_WINDOW, _NET_CLIENT_LIST, _NET_CLIENT_LIST_STACKING, _NET_CLOSE_WINDOW,
_NET_CURRENT_DESKTOP, _NET_DESKTOP_NAMES, _NET_DESKTOP_VIEWPORT, _NET_NUMBER_OF_DESKTOPS, _NET_SUPPORTED,
_NET_SYSTEM_TRAY_S0, _NET_SYSTEM_TRAY_OPCODE, _NET_SYSTEM_TRAY_ORIENTATION, _NET_SYSTEM_TRAY_ORIENTATION_HORZ,
_NET_SYSTEM_TRAY_VISUAL, _NET_WM_ALLOWED_ACTIONS, _NET_SUPPORTING_WM_CHECK, _NET_WM_STATE_DEMANDS_ATTENTION,
_NET_WM_STATE_HIDDEN, _NET_WM_DESKTOP, _NET_WM_FULL_PLACEMENT, _NET_WM_STATE_FULLSCREEN, _NET_WM_ICON,
_NET_WM_NAME, _NET_WM_STATE, WM_COLORMAP_WINDOWS, _NET_WM_STATE_MAXIMIZED_VERT, _NET_WM_STATE_MAXIMIZED_HORZ,
_NET_WM_STATE_STAYS_ON_TOP, _NET_WM_STATE_STICKY, _NET_WM_WINDOW_OPACITY, _NET_WM_WINDOW_TYPE,
_NET_WM_WINDOW_TYPE_DOCK, _NET_WM_MOVERESIZE, _NET_WM_USER_TIME
```

## \_NET\_SYSTEM\_TRAY\_S0

This is an atom that is used in relation to creating a [system tray](Systray) and is used to set
the systray window as the managing systray windows.

## \_NET\_SYSTEM\_TRAY\_OPCODE

This is an atom that indicates that a window wants to be added as a [systray](Systray) icon and this
is received and handled via a client message.

## \_NET\_SYSTEM\_TRAY\_ORIENTATION

This is an atom that is used in relation to creating a system tray and and it indicates how it is
oriented (i.e. is it a vertical or horizontal system tray).

The property is set on the systray window itself.

## \_NET\_SYSTEM\_TRAY\_ORIENTATION\_HORZ

This is an atom that is used when setting the system tray orientation above. There are at the time
of writing no support for a system tray that has vertical orientation.

## \_NET\_SYSTEM\_TRAY\_VISUAL

This is an atom of type XA_VISUALID that is used in relation to creating a system tray and it
contains a reference to the visual ID used for the display.

The property is set on the systray window itself.

## \_NET\_WM\_ALLOWED\_ACTIONS

This is a property that is set on the client window indicating what actions the window is allowed
to perform.

```c
_NET_WM_ALLOWED_ACTIONS(ATOM) = _NET_WM_ACTION_MOVE, _NET_WM_ACTION_RESIZE, _NET_WM_ACTION_MINIMIZE,
_NET_WM_ACTION_SHADE, _NET_WM_ACTION_STICK, _NET_WM_ACTION_MAXIMIZE_HORZ, _NET_WM_ACTION_MAXIMIZE_VERT,
_NET_WM_ACTION_FULLSCREEN, _NET_WM_ACTION_CHANGE_DESKTOP, _NET_WM_ACTION_CLOSE, _NET_WM_ACTION_ABOVE,
_NET_WM_ACTION_BELOW
```

## \_NET\_SUPPORTING\_WM\_CHECK

This is a property that the window manager is required to set on the root window to be the ID of
a child window created by the window manager itself. This is in order to indicate that a compliant
window manager is active.

The child window must also have the same property set referring to the ID of the window itself. The
child window must also have the \_NET\_WM\_NAME property set to the name of the window manager.

In practice this is used by client windows to determine whether a conforming window manager is
present or not.

```c
_NET_SUPPORTING_WM_CHECK(WINDOW): window id # 0x60002b
```

Refer to https://specifications.freedesktop.org/wm-spec/1.4/ar01s03.html.

## \_NET\_WM\_DESKTOP

This is a property that the window manager sets on client windows to indicate which workspace they
are on.

```c
_NET_WM_DESKTOP(CARDINAL) = 8
```

If this received as a client message then the client window will be moved to the desired workspace.

## \_NET\_WM\_FULL\_PLACEMENT

This atom is a hint in the \_NET\_SUPPORTED list that announces that the window manager performs
reasonable window placement for all window types it supports. This is meant as an indication for
client windows to desist trying to manage windows on their own.

Refer to https://specifications.freedesktop.org/wm-spec/latest/ar01s07.html.

## \_NET\_WM\_STATE\_FULLSCREEN

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

A client receiving this will go into or out of [fullscreen](Fullscreen).

## \_NET\_WM\_ICON

This is property that windows use to provide the desired icon for display purposes.

If the atom is received via a property notification then the icon for the client will be updated.

Refer to the [FlexWinTitle](FlexWinTitle_Module#icons) bar module for more details.

## \_NET\_WM\_STATE\_DEMANDS\_ATTENTION

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

A client receiving this will be marked as [urgent](Urgent).

## \_NET\_WM\_STATE\_HIDDEN

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

A client receiving this will be marked as [hidden](Hidden).

## \_NET\_WM\_STATE\_MAXIMIZED\_VERT

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

A client receiving this will become [floating](Floating) and be maximised vertically.

This is typically used in combination with \_NET\_WM\_STATE\_MAXIMIZED\_HORZ to maximise a window
to span the entire workspace.

This is what makes the maximise button in GTK applications work.

If the client window is already in a maximized state when receiving this message then the window
will revert back to what it was previous to being maximised.

## \_NET\_WM\_STATE\_MAXIMIZED\_HORZ

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

A client receiving this will become [floating](Floating) and be maximised horizontally.

This is typically used in combination with \_NET\_WM\_STATE\_MAXIMIZED\_VERT to maximise a window
to span the entire workspace.

This is what makes the maximise button in GTK applications work.

If the client window is already in a maximized state when receiving this message then the window
will revert back to what it was previous to being maximised.


## \_NET\_WM\_STATE\_SKIP\_TASKBAR

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

A client receiving this will get the [SkipTaskbar](SkipTaskbar) flag set which prevents the client
window title from being shown in the bar.

## \_NET\_WM\_STATE\_STAYS\_ON\_TOP

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

This message will set, remove or toggle the [AlwaysOnTop](AlwaysOnTop) flag for the client.

## \_NET\_WM\_STATE\_STICKY

This atom state handled when a client message of type \_NET\_WM\_STATE is received for a client
window.

This message will set, remove or toggle the [Sticky](Sticky) flag for the client.

## \_NET\_WM\_MOVERESIZE

If this atom is received via a client message then the [resizemouse](resizemouse) function will be
triggered for the window the message was for.

This is used by some applications when clicking close to the window border.

## \_NET\_WM\_USER\_TIME

This is an atom that is typically sent via a property notification when focusing on or typing in
windows.

This property is ignored by the window manager.

## \_NET\_WM\_NAME

The property is primarily used to retrieve the window title of client windows.

This property is used for the root window to set the name of the window manager.

If the atom is received as part of a property notification then the window title of the client will
be updated.

## \_NET\_WM\_STATE

This atom is used via client messages to change the state of a client window.

The state change is determined by the atom the client message refers to, see:
* \_NET\_WM\_STATE\_FULLSCREEN
* \_NET\_WM\_DEMANDS\_ATTENTION
* \_NET\_WM\_STATE\_STAYS\_ON\_TOP
* \_NET\_WM\_STATE\_STICKY
* \_NET\_WM\_STATE\_MAXIMIZED\_VERT
* \_NET\_WM\_STATE\_MAXIMIZED\_HORZ

## \_NET\_WM\_WINDOW\_OPACITY

This is a property that indicates the window's desired opacity. This depends on a compositor that
takes the property into account.

Refer to the [changeopacity](changeopacity) function.

## \_NET\_WM\_WINDOW\_TYPE

This property indicates the window type for a client window.

This is used as a filter for [client rules](Client_Rules) and is often used to make dialog, utility,
toolbar, splash and popup menus floating by default.

This is also used to ensure that dock and desktop windows are not [managed](Unmanaged) by the
window manager.

```c
_NET_WM_WINDOW_TYPE(ATOM) = _NET_WM_WINDOW_TYPE_DIALOG
```

## \_NET\_WM\_WINDOW\_TYPE\_DOCK

This is a property that indicates that the window is a dock.

This property is set on the [systray](Systray) window.

## \_NET\_WM\_ACTION\_MOVE

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be moved.

## \_NET\_WM\_ACTION\_RESIZE

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be [resized](resizemouse).

## \_NET\_WM\_ACTION\_MINIMIZE

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be minimised.

## \_NET\_WM\_ACTION\_SHADE

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be shaded.

## \_NET\_WM\_ACTION\_STICK

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be made [sticky](Sticky).

## \_NET\_WM\_ACTION\_MAXIMIZE\_HORZ

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be maximised horizontally.

## \_NET\_WM\_ACTION\_MAXIMIZE\_VERT

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be maximized vertically.

## \_NET\_WM\_ACTION\_FULLSCREEN

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to go into [fullscreen](Fullscreen) mode.

## \_NET\_WM\_ACTION\_CHANGE\_DESKTOP

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to change workspace.

## \_NET\_WM\_ACTION\_CLOSE

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be closed.

## \_NET\_WM\_ACTION\_ABOVE

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be placed above other windows.

## \_NET\_WM\_ACTION\_BELOW

This atom is used for the \_NET\_WM\_ALLOWED\_ACTIONS list to indicate that applications are
allowed to request the window to be placed below other windows.

## \_MOTIF\_WM\_HINTS

If this atom is received via property notifications then the motif hints for the client window will
be updated.

The atom is used to indicate to the window manager how window decorations should be handled.
As this is not a reparenting window manager the motif hints will only have an effect on whether the
window border is drawn or not.

## MANAGER

This is an atom that is used internally when creating a [system tray](Systray).

## \_XEMBED

This is an atom that is used to notify an application that their systray icon has now been embedded
into the systray.

## \_XEMBED\_INFO

This is a property containing Xembed information that is set on a system tray icon window.

```c
_XEMBED_INFO(_XEMBED_INFO) = 0x0, 0x1
```

## \_IS\_FLOATING

This is a custom property that is set on all windows managed by the window manager and it has a
value indicating whether or not the window is floating.

```c
_IS_FLOATING(CARDINAL) = 1
```

This can be used by compositors to only draw shadows on floating windows as an example.

Refer to the [Floating](Floating) topic.


---

Furthermore there are a series of custom properties that are set on client windows and the root
window to allow for a seamless experience when doing a live restart of the window manager.

Refer to the [restart](restart) function for more details on this.

## \_DUSK\_CLIENT\_FLAGS1

Custom property that is set on a client window so that it can retain client flags set across
restarts. This contains the lower 32 bits of the 64 bit unsigned long value that stores client
flags.

```c
_DUSK_CLIENT_FLAGS1(CARDINAL) = 8454144
```

## \_DUSK\_CLIENT\_FLAGS2

Custom property that is set on a client window so that it can retain client flags set across
restarts. This contains the upper 32 bits of the 64 bit unsigned long value that stores client
flags.

```c
_DUSK_CLIENT_FLAGS2(CARDINAL) = 536870912
```

## \_DUSK\_CLIENT\_FIELDS

Cusom property that is set on a client window so that it can retain additional data such as which
workspace it belongs to, which [scratchkey](Scratchpads) it has if any and the window's order number
relative to other client windows on the same workspace.

```c
_DUSK_CLIENT_FIELDS(CARDINAL) = 70
```

## \_DUSK\_WORKSPACE\_\#

Custom properties that are set on the root window to persist workspace information across restarts.

One atom is set per workspace and the atom contains a 32 bit value that has a binary representation
on the following form:

```
000|1|0|0000|0000|0001|0001|000|000|001|0|1
   | | |    |    |    |    |   |   |   | |-- ws->visible
   | | |    |    |    |    |   |   |   |-- ws->pinned
   | | |    |    |    |    |   |   |-- ws->nmaster
   | | |    |    |    |    |   |-- ws->nstack
   | | |    |    |    |    |-- ws->mon
   | | |    |    |    |-- ws->ltaxis[LAYOUT] (i.e. split)
   | | |    |    |-- ws->ltaxis[MASTER]
   | | |    |-- ws->ltaxis[STACK]
   | | |-- ws->ltaxis[STACK2]
   | |-- mirror layout (indicated by negative ws->ltaxis[LAYOUT])
   |-- ws->enablegaps
```

This means that the following will be retained following a restart:
* the layout and all aspects pertaining to that
* which monitor the workspace was on
* whether the workspace was being viewed or not
* whether the workspace was pinned to the monitor or not

```c
_DUSK_WORKSPACE_8(CARDINAL) = 268437508
```

## \_DUSK\_FLOATPOS\_\#

Custom atom that stores the client window's floating position on a per monitor basis.

Refer to the [Save Floats](Save_Floats) page for more information.

```c
_DUSK_FLOATPOS_0(CARDINAL) = 57610748
```

## \_DUSK\_FLOATSIZE\_\#

Custom atom that stores the client window's floating size on a per monitor basis.

Refer to the [Save Floats](Save_Floats) page for more information.

```c
_DUSK_FLOATSIZE_0(CARDINAL) = 43517470
```

---

Back to [Features](Features).
