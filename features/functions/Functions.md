The term `Function` in the context of the window manager refers to features that can be triggered
via keybindings or via external commands.

One way to think of them are as actionable features.

Not all functions have default keybindings, but these can be added in the `keys` section
of the [config.h](Configuration) file if need be. Alternatively such functions can be called by
external commands.

Not _all_ functions can be called by external commands, but for functions where this is supported
they are generally triggered with the `run_command` subcommand like this:

```sh
$ duskc run_command <function> <?arg?>
```

where the presence of an argument and the value passed depends on the function.

The command will return an error if there is anything wrong with the function name or the argument
passed.

If the command returns `{"result":"success"}` then this means that the function was called, but
ultimately this does not in any way suggest that the evaluation of the function had a positive
outcome.

The output of the command can be silenced with the `--ignore-reply` flag.

| Topic      | Function  | Description  |
|------------|-----------|--------------|
| [Attach](Attach) | [setattachdefault](setattachdefault) | Changes the default attach method for new client windows |
| [Bar](Bar) | [focuswin](focuswin) | Allows focusing on clients by left-clicking window titles in the bar |
| [Bar](Bar) | [showhideclient](showhideclient) | Allows hiding and revealing hidden clients by right-clicking window titles in the bar |
| [Bar](Bar) | [togglebar](togglebar) | Toggles the display of the bar on and off for the current monitor |
| [Bar](Bar) | [togglebarpadding](togglebarpadding) | Helper function to toggle the bar padding on and off |
| [Bar](Bar) | [togglecompact](togglecompact) | Helper function to toggle compact view on and off |
| [Bar](Bar) | [showbar](showbar) | Combines with hidebar to temporarily show a bar while a key combination is held down |
| [Bar](Bar) | [hidebar](hidebar) | Combines with showbar to hide the bar when a key combination is released |
| [Bar](Bar) | [setstatus](setstatus) | Used externally to set custom statuses |
| [Bar](Bar) | [statusclick](statusclick) | Handles button clicks for statuses on the bar |
| [Flags](Flags) | [toggleclientflag](toggleclientflag) | Manually toggle client flags for testing purposes |
| [Floating](Floating) | [floatpos](floatpos) | Used to control the size and position of floating windows |
| [Floating](Floating) | [movemouse](movemouse) | Move floating windows around using the mouse |
| [Floating](Floating) | [moveorplace](moveorplace) | Move or place the window depending on whether it is floating or not |
| [Floating](Floating) | [resizemouse](resizemouse) | Change the size of floating windows using the mouse |
| [Floating](Floating) | [resizeorcfacts](resizeorcfacts) | Resize the window depending on whether it if floating or not |
| [Floating](Floating) | [rioresize](rioresize) | Resize the current window using slop |
| [Floating](Floating) | [unfloatvisible](unfloatvisible) | Makes all floating windows on the current workspace tiled |
| [Floating](Floating) | [togglefloating](togglefloating) | Makes clients switch between tiled and floating mode |
| [Floating](Floating) | [togglesticky](togglesticky) | Toggles the Sticky flag for the selected client |
| [Focus](Focus) | [focusdir](focusdir) | Directional focus on clients rather than just up and down the stack |
| [Focus](Focus) | [focusmaster](focusmaster) | Change focus to the first tiled client on the active workspace |
| [Focus](Focus) | [focusmon](focusmon) | Changes which monitor has focus |
| [Focus](Focus) | [focusstack](focusstack) | Focus on clients up and down the stack across workspaces |
| [Focus](Focus) | [focusurgent](focusurgent) | Focus on the first client marked as being urgent |
| [Focus](Focus) | [stackfocus](stackfocus) | Focus clients at specific positions in the client stack on a workspace |
| [Focus](Focus) | [switchcol](switchcol) | Changes focus between the master area and the stack area |
| [Fullscreen](Fullscreen) | [togglefullscreen](togglefullscreen) | Moves the current client into and out of fullscreen mode |
| [Fullscreen](Fullscreen) | [togglefakefullscreen](togglefakefullscreen) | Enables or disables fake fullscreen for the current client |
| [Functionality](Functionality) | [enable](enable) | Enables optional features |
| [Functionality](Functionality) | [disable](disable) | Disables optional features |
| [Functionality](Functionality) | [toggle](toggle) | Toggles optional features |
| [Gaps](Gaps) | [defaultgaps](defaultgaps) | Resets the gaps for the current monitor back to the default configuration |
| [Gaps](Gaps) | [incrgaps](incrgaps) | Increments or decrements all gaps |
| [Gaps](Gaps) | [incrigaps](incrigaps) | Increments or decrements all inner gaps |
| [Gaps](Gaps) | [incrogaps](incrogaps) | Increments or decrements all outer gaps |
| [Gaps](Gaps) | [incrohgaps](incrohgaps) | Increments or decrements outer horizontal gaps |
| [Gaps](Gaps) | [incrovgaps](incrovgaps) | Increments or decrements outer vertical gaps |
| [Gaps](Gaps) | [incrihgaps](incrihgaps) | Increments or decrements inner horizontal gaps |
| [Gaps](Gaps) | [incrivgaps](incrivgaps) | Increments or decrements inner vertical gaps |
| [Gaps](Gaps) | [togglegaps](togglegaps) | Enables or disables gaps on the current workspace |
| [Gaps](Gaps) | [setgapsex](setgapsex) | External function that allows for all gaps to be specified in one call |
| [Layout](Layout) | [cyclelayout](cyclelayout) | Cycles through the predefined layouts |
| [Layout](Layout) | [mirrorlayout](mirrorlayout) | Creates a reversed view (mirror) of the current layout |
| [Layout](Layout) | [rotatelayoutaxis](rotatelayoutaxis) | Cycles through the various layout axes in a flextile-deluxe layout |
| [Layout](Layout) | [setlayoutaxisex](setlayoutaxisex) | Sets flextile-deluxe layout split or arrangements externally |
| [Layout](Layout) | [setlayout](setlayout) | Internal function to set the layout via index |
| [Layout](Layout) | [layoutconvert](layoutconvert) | Switches between horizontal and vertical orientation of the layout |
| [Marking](Marking) | [mark](mark) | Marks the selected client for group action |
| [Marking](Marking) | [markall](markall) | Marks all clients on the current workspace for group action |
| [Marking](Marking) | [markmouse](markmouse) | Allows for clients to be marked and unmarked using the mouse |
| [Marking](Marking) | [togglemark](togglemark) | Toggles the marked status for the current client |
| [Marking](Marking) | [unmark](unmark) | Unmarkes the selected client |
| [Marking](Marking) | [unmarkall](unmarkall) | Unmarks all marked clients across all workspaces |
| [Monitor](Monitor) | [clienttomon](clienttomon) | Move the selected window to an adjacent monitor |
| [Monitor](Monitor) | [clientstomon](clientstomon) | Move all windows on the current workspace to an adjacent monitor |
| [Scratchpads](Scratchpads) | [removescratch](removescratch) | Removes scratchpad assignment for the selected client |
| [Scratchpads](Scratchpads) | [setscratch](setscratch) | Adds scratchpad assignment for the selected client |
| [Scratchpads](Scratchpads) | [togglescratch](togglescratch) | Toggles scratchpad clients into or out of view |
| [Swallow](Swallow) | [swallow](swallow_function) | Force all marked clients to be swallowed by the selected client |
| [Swallow](Swallow) | [swallowmouse](swallowmouse) | Allows for one window to swallow another using the mouse |
| [Swallow](Swallow) | [unswallow](unswallow) | Force the selected client to unswallow the most recently swallowed client |
| [System](System) | [restart](restart) | Seamlessly restarts the window manager |
| [System](System) | [quit](quit) | Exits the window manager |
| [Tiled](Tiled) | [dragcfact](dragcfact) | Adjusts the tiled size of a client window compared to other clients within the same area |
| [Tiled](Tiled) | [dragmfact](dragmfact) | Adjusts the master area size of the layout compared to the stack area(s) |
| [Tiled](Tiled) | [incnmaster](incnmaster) | Increases or decreases the number of clients in the master area |
| [Tiled](Tiled) | [incnstack](incnstack) | Increases or decreases the number of clients in the primary stack area for dual stack layouts |
| [Tiled](Tiled) | [rotatestack](rotatestack) | Rotate all clients around to have the desired client become the master window |
| [Tiled](Tiled) | [inplacerotate](inplacerotate) | Rotates all clients around within their respective area (master or stack) |
| [Tiled](Tiled) | [placedir](placedir) | Directional movement of clients rather than just up and down the stack |
| [Tiled](Tiled) | [placemouse](placemouse) | Change the tiled position of a window using the mouse |
| [Tiled](Tiled) | [pushup](pushup) | Push a client up the client stack on a workspace |
| [Tiled](Tiled) | [pushdown](pushdown) | Push a client down the client stack on a workspace |
| [Tiled](Tiled) | [setcfact](setcfact) | Increases or decreases the the size of the client respective to other client windows in the same area |
| [Tiled](Tiled) | [setmfact](setmfact) | Increases or decreases the the size of the master area |
| [Tiled](Tiled) | [stackpush](stackpush) | Push clients to specific positions in the client stack on a workspace |
| [Tiled](Tiled) | [stackswap](stackswap) | Swap clients at specific positions in the client stack on a workspace |
| [Tiled](Tiled) | [transfer](transfer) | Move a client between master and stack areas while adjusting nmaster |
| [Tiled](Tiled) | [transferall](transferall) | Swap all clients between master and stack areas while adjusting nmaster |
| [Tiled](Tiled) | [zoom](zoom) | Moves the currently selected client to become the new master |
| [Window](Window) | [changeopacity](changeopacity) | Changes the opacity of a window during runtime |
| [Window](Window) | [killclient](killclient) | Kills the selected client on the current workspace |
| [Window](Window) | [killunsel](killunsel) | Kills all but the selected client on the current workspace |
| [Window](Window) | [riospawn](riospawn) | Draw the area where a window will spawn using a selection tool |
| [Window](Window) | [spawn](spawn) | Used to start new processes like dmenu or a new terminal |
| [Window](Window) | [setborderpx](setborderpx) | Changes the border size of clients during runtime |
| [Window](Window) | [togglenomodbuttons](togglenomodbuttons) | Enables or disables the use of button bindings that have no modifiers |
| [Workspaces](Workspaces) | [enablews](enablews) | Enables or disables a workspace by right-clicking the workspace icon on the bar |
| [Workspaces](Workspaces) | [enablewsbyindex](enablewsbyindex) | Enables the nth workspace on the current monitor in addition to the current workspace |
| [Workspaces](Workspaces) | [enablewsbyname](enablewsbyname) | Enables the workspace with a given name in addition to the current workspace |
| [Workspaces](Workspaces) | [comboviewwsbyindex](comboviewwsbyindex) | Changes the view to one or more workspace with a given index on the current monitor |
| [Workspaces](Workspaces) | [comboviewwsbyname](comboviewwsbyname) | Changes the view to one or more workspaces with a given name |
| [Workspaces](Workspaces) | [movews](movews) | Move a client window to another workspace by clicking on the workspace icon on the bar |
| [Workspaces](Workspaces) | [movewsdir](movewsdir) | Move a client to the workspace on the immediate left or right of the active workspace |
| [Workspaces](Workspaces) | [movetowsbyindex](movetowsbyindex) | Moves the currently active window to the workspace with a given name |
| [Workspaces](Workspaces) | [movetowsbyname](movetowsbyname) | Moves the currently active window to the nth workspace on the current monitor |
| [Workspaces](Workspaces) | [sendtowsbyindex](sendtowsbyindex) | Moves the currently active window to the workspace with a given name while inverting ViewOnWs functionality |
| [Workspaces](Workspaces) | [sendtowsbyname](sendtowsbyname) | Moves the currently active window to the nth workspace on the current monitor while inverting ViewOnWs functionality |
| [Workspaces](Workspaces) | [movealltowsbyindex](movealltowsbyindex) | Moves all windows on the current workspace to the nth workspace on the current monitor |
| [Workspaces](Workspaces) | [movealltowsbyname](movealltowsbyname) | Moves all windows on the current workspace to a workspace with a given name |
| [Workspaces](Workspaces) | [moveallfromwsbyindex](moveallfromwsbyindex) | Moves all windows from the nth workspace on the current monitor to the current workspace |
| [Workspaces](Workspaces) | [moveallfromwsbyname](moveallfromwsbyname) | Moves all windows from a workspace with a given name to the current workspace |
| [Workspaces](Workspaces) | [swapws](swapws) | Swaps all clients on the current workspace with all clients on another workspace by clicking on the workspace icon on the bar |
| [Workspaces](Workspaces) | [swapwsbyindex](swapwsbyindex) | Swaps all clients on the current workspace with all clients on the nth workspace on the current monitor |
| [Workspaces](Workspaces) | [swapwsbyname](swapwsbyname) | Swaps all clients on the current workspace with all clients on the workspace with a given name |
| [Workspaces](Workspaces) | [togglepinnedws](togglepinnedws) | Used to pin or unpin the current workspace to / from the current monitor |
| [Workspaces](Workspaces) | [togglews](togglews) | Toggle to the previously viewed workspace on the current monitor |
| [Workspaces](Workspaces) | [viewallwsonmon](viewallwsonmon) | View all workspaces assigned to the current monitor |
| [Workspaces](Workspaces) | [viewalloccwsonmon](viewalloccwsonmon) | View all workspaces assigned to the current monitor that have clients |
| [Workspaces](Workspaces) | [viewselws](viewselws) | Change the view to only show the workspace of the selected client |
| [Workspaces](Workspaces) | [viewws](viewws) | View a workspace by left-clicking on the workspace icon on the bar |
| [Workspaces](Workspaces) | [viewwsbyindex](viewwsbyindex) | Changes the view to the the nth workspace on the current monitor |
| [Workspaces](Workspaces) | [viewwsbyname](viewwsbyname) | Changes the view to the the workspace with a given name |
| [Workspaces](Workspaces) | [viewwsdir](viewwsdir) | View the workspace on the immediate left or right of the active workspace |
| [Xresources](Xresources) | [xrdb](xrdb) | Reload X resources during runtime |

Back to [Features](Features).
