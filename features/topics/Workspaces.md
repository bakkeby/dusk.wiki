A workspace in the context of the window manager is that what holds (or owns) a set of clients.

By default there are 9 workspaces available represented by the numbers 1 through 9.

The workspace area, i.e. where the clients are drawn, is restricted to a monitor. This is in
contrast to most desktop environments where the workspace typically span across all monitors.

Workspaces can be moved freely across monitors unless they are *pinned* to a specific monitor.

More than one workspace can be viewed simultaneously on a single monitor, in which case the
workspace area will be divided evenly between the visible workspaces.

## Configuration

Workspaces are defined in the `wsrules` array in config.h.

```c
static const WorkspaceRule wsrules[] = {
	/*                                                                     ------ icons ------
	   name,  monitor,  pinned,  layout,  mfact,  nmaster,  nstack,  gaps, def,   vac,  occ,  */
	{  "1",   -1,       0,       0,       -1,    -1,       -1,      -1,    "𝟣",   "",   "𝟭", },
	{  "2",   -1,       0,       9,       .80,   -1,       -1,      -1,    "𝟤",   "",   "𝟮", },
	{  "3",   -1,       0,       0,       -1,    -1,       -1,      -1,    "𝟥",   "",   "𝟯", },
	{  "4",   -1,       0,       0,       -1,    -1,       -1,      -1,    "𝟦",   "",   "𝟰", },
	{  "5",   -1,       0,       0,       -1,    -1,       -1,      -1,    "𝟧",   "",   "𝟱", },
	{  "6",   -1,       0,       0,       -1,    -1,       -1,      -1,    "𝟨",   "",   "𝟲", },
	{  "7",   -1,       0,       10,      .75,   -1,       -1,      -1,    "𝟩",   "",   "𝟳", },
	{  "8",   -1,       0,       1,       -1,    -1,       -1,      -1,    "𝟪",   "",   "𝟴", },
	{  "9",   -1,       0,       0,       -1,    -1,       -1,      -1,    "𝟫",   "",   "𝟵", },
};
```

These rules define the workspaces that are available, which monitor they are initially assigned to
and whether the workspace is pinned to that monitor.

Additionally the rules specify the icons used for the workspace as well as the initial layout.

The `name` of the workspace is used as a reference for internal configuration as well as for
external commands. Optionally workspace names can also be shown in the bar if the
[AltWorkspaceIcons](AltWorkspaceIcons) functionality is enabled.

The `monitor` index indicates which monitor the workspace is to start on by default. Workspaces
where the monitor index is set to `-1` will be distributed evenly across the available monitors.
Refer to the [Monitor](Monitor) page for details on multi-monitor setup.

The `pinned` option indicates whether or not the workspace is also pinned to the monitor it is
assigned to. A pinned workspace can not be moved between monitors when activated or enabled.

The `layout` index indicates which layout the workspace is to start with by default. The index
comes from the `layouts` array in [config.h](Configuration#layouts). Refer to the [Layout](Layout)
page for more details on layouts.

The `mfact` value indicates the master / stack factor that the workspace is to start with by
default. This is what controls the size of the master area compared to the stack area in most, but
not all, layouts. If this is set to `-1` then it will default to whatever the global setting is set
to in [config.h](Configuration#mfact).

The `nmaster` value indicates the number of clients that should be placed in the master area for
master and stack layouts. If this is set to `-1` then it will default to whatever the global setting
is set to in [config.h](Configuration#nmaster).

The `nstack` value indicates the number of clients that should be placed in the stack area for dual
stack layouts. If this is set to `-1` then it will default to whatever the global setting
is set to in [config.h](Configuration#nstack).

The `gaps` value indicates whether or not gaps are enabled for the workspace. If this is set to `-1`
then it will default to whatever the global `enablegaps` setting is set to in
[config.h](Configuration#enablegaps).

For information on workspace icons, represented by the last three fields of each workspace rule,
refer to the [Workspace](Workspace_Module#icons) bar module.

### Keybindings

Refer to the `WSKEYS` macro in [config.h](Configuration#wskeys) for instructions on how to add
keybindings for additional workspaces.

Refer to the [Workspace](Workspace_Module#clicks) module for instructions for how to change button
bindings to handle clicks on workspace icons in the bar.

## Functions

Here is a list of functions relating to workspaces.

| Function  | Description  |
|-----------|--------------|
| [enablews](enablews) | Enables or disables a workspace by right-clicking the workspace icon on the bar |
| [enablewsbyname](enablewsbyname) | Enables the workspace with a given name in addition to the current workspace |
| [comboviewwsbyname](comboviewwsbyname) | Changes the view to one or more workspace with a given name |
| [movews](movews) | Move a client window to another workspace by clicking on the workspace icon on the bar |
| [movewsdir](movewsdir) | Move a client to the workspace on the immediate left or right of the active workspace |
| [movetowsbyname](movetowsbyname) | Moves the currently active window to the workspace with a given name |
| [movealltowsbyname](movealltowsbyname) | Moves all windows on the current workspace to a workspace with a given name |
| [moveallfromwsbyname](moveallfromwsbyname) | Moves all windows from a workspace with a given name to the current workspace |
| [swapws](swapws) | Swaps all clients on the current workspace with all clients on another workspace by clicking on the workspace icon on the bar |
| [swapwsbyname](swapwsbyname) | Swaps all clients on the current workspace with all clients on the workspace with a given name |
| [togglepinnedws](togglepinnedws) | Used to pin or unpin the current workspace to / from the current monitor |
| [viewallwsonmon](viewallwsonmon) | View all workspaces assigned to the current monitor |
| [viewalloccwsonmon](viewalloccwsonmon) | View all workspaces assigned to the current monitor that have clients |
| [viewselws](viewselws) | Change the view to only show the workspace of the selected client |
| [viewws](viewws) | View a workspace by left-clicking on the workspace icon on the bar |
| [viewwsbyname](viewwsbyname) | Changes the view to the the workspace with a given name |
| [viewwsdir](viewwsdir) | View the workspace on the immediate left or right of the active workspace |

## Functionality

Here is a list of functionality that are related to workspaces.

| Functionality   | Description   |
|-----------------|---------------|
| [ViewOnWs](ViewOnWs) | Follow a window to the workspace it is being moved to |
| [GreedyMonitor](GreedyMonitor) | Disables swap of workspaces between monitors |

## Flags

Here is a list of flags that are related to workspaces.

| Flag   | Description   |
|--------|---------------|
| [SwitchWorkspace](SwitchWorkspace) | Automatically moves you to the workspace of the newly opened application |
| [EnableWorkspace](EnableWorkspace) | Enables the workspace of the newly opened application in addition to your existing viewed workspaces |
| [RevertWorkspace](RevertWorkspace) | If SwitchWorkspace or EnableWorkspace, closing that window reverts the view back to what it was previously |

---

Back to [Features](Features).
