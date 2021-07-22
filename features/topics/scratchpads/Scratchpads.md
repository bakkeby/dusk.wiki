
The general idea of scratchpads is to have a window that you can quickly open to make some quick
notes and then hide again, much like a physical scratchpad or notebook.

When it comes to window managers the term scratchpads have become synonymous with windows that pop
in and out of existence on demand (i.e. using keybindings).

In practice any window can be used as a scratchpad, for example a web browser or even a combination
of multiple windows.

Scratchpads can complement your workflow in the most delightful ways.

![scratchpads.gif](features/topics/scratchpads/scratchpads.gif)

## Features
* launch an application (e.g. a terminal) and toggle visibility using a keybinding
* scratchpads can be tiled or floating
* optionally scratchpads can automatically hide when you move to other workspaces
* arbitrary windows can be assigned to a scratch key
* assign multiple windows to a scratch key, toggle them on and off in unison
* toggling the scratchpad on another monitor moves the scratchpad across and centers it on the
  screen
* toggling multiple scratchpads on another monitor moves the scratchpads across with positions
  relative to the aspect ratio of the two monitors
* toggling multiple scratchpads where windows reside on separate monitors leaves scratchpads in place

## Configuration

Scratchpads are set up similarly to normal [spawn](spawn) commands with the exception that they
specify a unique "scratch key" character that is set on a client identifying it as a particular
scratchpad.

Refer to the [scratchpad commands](Configuration#scratchpad-commands) and
[SCRATCHKEYS](Configuration#scratchkeys) macro in `config.h` for more details.

## Functions

Here is a list of functions relating to scratchpads.

| Function  | Description  |
|-----------|--------------|
| [removescratch](removescratch) | Removes scratchpad assignment for the selected client |
| [setscratch](setscratch) | Adds scratchpad assignment for the selected client |
| [togglescratch](togglescratch) | Toggles scratchpad clients into or out of view |

## Functionality

Here is a list of functionality that is directly related to tiled windows.

| Functionality  | Description  |
|----------------|--------------|
| [AutoHideScratchpads](AutoHideScratchpads) | Automatically hide open scratchpads when moving to another workspace |

## Flags

Here is a list of client flags relating to scratchpads.

| Flag   | Description   |
|--------|---------------|
| [ScratchpadStayOnMon](ScratchpadStayOnMon) | Prevents the scratchpad from being moved to the active monitor when toggled |
| [Invisible](Invisible) | By default all clients are visible, used by scratchpads to hide clients |

---

## Alternatives

A standalone alternative for scratchpads would be [tdrop](https://github.com/noctuid/tdrop) which
is a very capable bash script which uses xdotool under the hood.

Two main things to note about it in terms of compatibility with dusk or dwm in general:
   - while you can resize the window while it is shown the tool won't restore the size when you
     hide and reveal the scratchpad window again
   - windows are unmapped when they are hidden by the tool, which means that a) the window is
     unmanaged on the window manager's side and b) any client rules matching the client will be
     re-applied every time the window is shown again

Another alternative is [jumpapp](https://github.com/mkropat/jumpapp) which is *probably* more of
tool for a desktop environment. This relies on rather comprehensive extended window manager hints
(EWMH) to work properly. It particularly relies on IconicState to hide client windows and appears
to expect that applying IconicState a second time will make the client go back to NormalState,
which seems to be outside of the specification.

---

Back to [Features](Features).
