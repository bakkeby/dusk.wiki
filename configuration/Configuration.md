This section outlines the various configuration options in `config.h` and what they do.

### borderpx

```c
static const unsigned int borderpx = 5;  /* border pixel of windows */
```

The border pixel determines the size of the coloured border around client windows. This will also
affect the size of the [bar border](BarBorder) if the functionality is enabled.

Also refer to the [setborderpx](setborderpx) function.

### snap

```c
static const unsigned int snap = 32;  /* snap pixel */
```

The `snap` value determines how far (in pixels) the mouse cursor have to move when moving or resizing
a tiled window before it *snaps* out of tiled and becomes floating.

The value is also used when moving a window using the mouse where if the window border is less than
`snap` pixels away from the monitor window area, which is the screen real estate less the space used
by the bars, then the window will *snap* to that edge.

Refer to the [movemouse](movemouse) and [resizemouse](resizemouse) functions.

### gap sizes

```c
static const unsigned int gappih = 5;  /* horiz inner gap between windows */
static const unsigned int gappiv = 5;  /* vert inner gap between windows */
static const unsigned int gappoh = 5;  /* horiz outer gap between windows and screen edge */
static const unsigned int gappov = 5;  /* vert outer gap between windows and screen edge */
```
The gap values determine the default inner and outer horizontal and vertical gap sizes.

Refer to the [Gaps](Gaps) topic.

### smartgaps_fact

```c
static const unsigned int smartgaps_fact = 0;  /* smartgaps factor when there is only one client; 0 = no gaps, 3 = 3x outer gaps */
```

The `smartgaps_fact` value either removes or exaggerates gaps when there is only a single client
visible on a workspace.

Refer to the [SmartGaps](SmartGaps) functionality.

### attachdefault

```c
static unsigned int attachdefault = AttachAside;  /* AttachMaster, AttachAbove, AttachSide, AttachBelow, AttachBottom */
```

The `attachdefault` setting controls where in the client stack a new window will appear by default.

Refer to [Attach](Attach) and the [setattachdefault](setattachdefault) function.

### initshowbar

```c
static const int initshowbar = 1;  /* 0 means no bar */
```

The `initshowbar` configuration item controls whether or not the bars are shown when the window
manager first starts up.

Refer to the [showbar](showbar) and [hidebar](hidebar) functions.

### bar_height

```c
static const int bar_height = 0;  /* 0 means derive from font, >= 1 explicit height */
```

By default the height of the bar is derived based on the [font](#fonts) size.

This can be overridden by explicitly setting the `bar_height` value.

### bar padding (outer)

```c
static const int vertpad = 5;  /* vertical (outer) padding of bar */
static const int sidepad = 5;  /* horizontal (outer) padding of bar */
```

The `vertpad` and `sidepad` settings add vertical and horizontal padding between the bar and the
edge of the monitor if the [BarPadding](BarPadding) functionality is enabled.

### floatpos default grid size

```c
static int floatposgrid_x = 5;  /* float grid columns */
static int floatposgrid_y = 5;  /* float grid rows */
```

The `floatposgrid_x` and `floatposgrid_y` controls the default grid size when using the floatpos
[grid placement](floatpos#grid-placement) feature.

### bar padding (inner)

```c
static const int horizpadbar = 2;  /* horizontal (inner) padding for statusbar (increases lrpad) */
static const int vertpadbar  = 0;  /* vertical (inner) padding for statusbar (increases bh, overridden by bar_height) */
```

When text is drawn on the bar there is some blank space that is added on the left of the text and
on the right of the text so that the text is not crammed to either side. This is referred to as
the left/right padding (`lrpad`) and by default this is equal to the height of the font used.

This value represents the total amount of padding and it is divided equally between the left and
right hand side of the text.

The `horizpadbar` setting can be used to adjust this value where a positive value will increase the
padding and a negative value will reduce it.

The bar height (`bh`) is by default set to the height of the font used. The `vertpadbar` setting
can be used to adjust the height of the bar where a positive value will increase the bar height and
a negative value will reduce it.

If the [bar_height](#bar_height) variable is set, however, then that will override the bar height
as well as this `vertpadbar` setting.

### slopspawnstyle

```c
static const char slopspawnstyle[] = "-t 0 -c 0.92,0.85,0.69,0.3 -o"; /* do NOT define -f (format) here */
```

The `slopspawnstyle` option affects the appearance and behaviour of the select operation when using
the [riospawn](riospawn) function.

### slopresizestyle

```c
static const char slopresizestyle[] = "-t 0 -c 0.92,0.85,0.69,0.3"; /* do NOT define -f (format) here */
```

The `slopresizestyle` option affects the appearance and behaviour of the select operation when using
the [rioresize](rioresize) function.

### systrayspacing

```c
static const unsigned int systrayspacing = 2;   /* systray spacing */
```

The `systrayspacing` setting controls the spacing between icons in the systray.

Refer to the [Systray](Systray) functionality.

### toggle_float_pos

```c
static const char *toggle_float_pos = "50% 50% 80% 80%"; // default floating position when triggering togglefloating
```

The `toggle_float_pos` setting defines the size and position of a window when it is first changed
from tiled to floating using the [togglefloating](togglefloating) function.

### defaultopacity

```c
static const double defaultopacity = 0;   /* client default opacity, e.g. 0.75. 0 means don't apply opacity */
```

The `defaultopacity` config controls the default opacity for new windows by setting the
\_NET\_WM\_WINDOW\_OPACITY property on the window.

This depends on that the compositor will take this property into account.

Refer to the [changeopacity](changeopacity) function.

### moveopacity

```c
static const double moveopacity = 0;   /* client opacity when being moved, 0 means don't apply opacity */
```

The `moveopacity` config can be used to change the transparency level of a window while it is being
moved.

Refer to the [movemouse](movemouse) function.

### resizeopacity

```c
static const double resizeopacity = 0;   /* client opacity when being resized, 0 means don't apply opacity */
```

The `resizeopacity` config can be used to change the transparency level of a window while it is
being resized.

Refer to the [resizemouse](resizemouse) function.

### placeopacity

```c
static const double placeopacity = 0;   /* client opacity when being placed, 0 means don't apply opacity */
```

The `placeopacity` config can be used to change the transparency level of a window while it is
being placed.

Refer to the [placemouse](placemouse) function.

### indicator types

```c
/* Indicators: see lib/bar_indicators.h for options */
static int wsindicatortype               = INDICATOR_BOTTOM_BAR_SLIM;
static int wspinnedindicatortype         = INDICATOR_TOP_RIGHT_PIN;
static int fakefsindicatortype           = INDICATOR_PLUS;
static int floatfakefsindicatortype      = INDICATOR_PLUS_AND_LARGER_SQUARE;
static int floatindicatortype            = INDICATOR_TOP_LEFT_LARGER_SQUARE;
static int tiledindicatortype            = INDICATOR_NONE;
```

Quotation forthcoming

### custom 2d indicators

```c
/* Custom indicators using status2d markup, e.g. enabled via INDICATOR_CUSTOM_3 */
static char *custom_2d_indicator_1 = "^c#00A523^^r0,h,w,2^"; // green underline
static char *custom_2d_indicator_2 = "^c#55cdfc^^r3,3,4,4^^c#E72608^^r4,4,2,2^"; // blue rectangle
static char *custom_2d_indicator_3 = "^f-10^^c#E72608^𐄛"; // example using a character as an indicator
static char *custom_2d_indicator_4 = "^c#E26F0B^^r0,h,w,1^^r0,0,1,h^^r0,0,w,1^^rw,0,1,h^"; // orange box
static char *custom_2d_indicator_5 = "^c#CB9700^^r0,h,w,1^^r0,0,w,1^"; // top and bottom lines
static char *custom_2d_indicator_6 = "^c#F0A523^^r6,2,1,-4^^r-6,2,1,-4^"; // orange vertical bars
```

Quotation forthcoming

### functionality

```c
static unsigned long functionality = 0
//	|AutoReduceNmaster // automatically reduce the number of master clients if one is closed
//	|SmartGaps // enables no or increased gaps if there is only one visible window
//	|SmartGapsMonocle // enforces no gaps in monocle layout
	|Systray // enables a systray in the bar
	|Swallow // allows terminals to swallow X applications started from the command line
	...
;
```

The `functionality` setting controls whether specific features are enabled or disabled.

The user can control which features are enabled by uncommenting or commenting out listed options
in this list.

Refer to the [Functionality](Functionality) page for more details.

### flexwintitle weights

```c
static int flexwintitle_masterweight     = 15; // master weight compared to hidden and floating window titles
static int flexwintitle_stackweight      = 4;  // stack weight compared to hidden and floating window titles
static int flexwintitle_hiddenweight     = 0;  // hidden window title weight
static int flexwintitle_floatweight      = 0;  // floating window title weight, set to 0 to not show floating windows
static int flexwintitle_separator        = borderpx; // width of client separator
```

The flexwintitle weights control the size of window titles in the bar. This allows for the window
title of a master client to be bigger than that of stack clients as an example.

The `flexwintitle_separator` value controls the amount of space between window titles in the bar.

Refer to the [flexwintitle](flexwintitle) page for more details.

### fonts

```c
static const char *fonts[]               = { "monospace:size=10" };
static const char dmenufont[]            = "monospace:size=10";
```

Quotation forthcoming

### colour variables

```c
static char normfgcolor[]                = "#C6BDBD";
static char normbgcolor[]                = "#180A13";
static char normbordercolor[]            = "#444444";
...
```

These are variables that define the colours that are used for the various colour schemes.

These variables are overridden by [Xresources](Xresources) if that functionality is enabled.

### alpha

```c
static const unsigned int baralpha = 0xc0;
static const unsigned int borderalpha = OPAQUE;
static const unsigned int alphas[][3] = {
	/*                       fg      bg        border     */
	[SchemeNorm]         = { OPAQUE, baralpha, borderalpha },
	[SchemeSel]          = { OPAQUE, baralpha, borderalpha },
	...
};
```

The alpha configuration controls the transparency levels of colours used in the bar and this is
defined on a per colour scheme basis.

The `baralpha` variable control the transparency level of the background colour.

The `borderalpha` variable control the transparency level of the window border.

The foreground colour is used for text and these are always opaque.

### colors

```c
static char *colors[][ColCount] = {
	/*                       fg                bg                  border                  */
	[SchemeNorm]         = { normfgcolor,      normbgcolor,        normbordercolor,        },
	[SchemeSel]          = { selfgcolor,       selbgcolor,         selbordercolor,         },
	...
};
```

The `colors` array defines the colours used for each colour scheme based on the
[colour variables](#colour-variables) seen earlier in the configuration file.

Each colour scheme consists of a foreground colour which is used for text, a background colour that
is used for the background in the bar, and a border colour that is used for the border around
windows.

Also refer to the [Xresources](Xresources) functionality.

### autostart

```c
static const char *const autostart[] = {
	"st", NULL,
	NULL /* terminate */
};
```

The `autostart` setting is a list of programs that are to start automatically alongside the window
manager when it starts.

Refer to the [autostart](autostart) feature.

### clientrules

```c
static const Rule clientrules[] = {
	...
	RULE(.class = "Xephyr", .flags = NoSwallow|Floating|Centered)
	RULE(.title = "Event Tester", .flags = NoSwallow)
};
```

The `clientrules` settings is a list of application specific rules that should apply when programs
start.

Refer to the [Client Rules](Client_Rules) page.

### bars

```c
static const BarDef bars[] = {
	/* monitor idx  vert   x     y      w     h     name  */
	{  0,      0,   0,    "0%    0%     100% -1h ", "Primary top" },
	{  0,      1,   0,    "0%    100%   100% -1h ", "Primary bottom" },
	{  1,      0,   0,    "0%    0%     100% -1h ", "Side top" },
	{  1,      1,   0,    "0%    100%   100% -1h ", "Side bottom" },
};
```

Quotation forthcoming

### barrules

```c
static const BarRule barrules[] = {
	/* monitor  bar    scheme   lpad rpad value  alignment               widthfunc                 drawfunc                 clickfunc                 name */
	{ -1,       0,     0,       0,   5,   0,     BAR_ALIGN_LEFT,         size_workspaces,          draw_workspaces,         click_workspaces,         "workspaces" },
	{ 'A',      0,     0,       5,   5,   0,     BAR_ALIGN_RIGHT,        size_systray,             draw_systray,            click_systray,            "systray" },
	...
};
```

Quotation forthcoming

### wsrules

```c
static const WorkspaceRule wsrules[] = {
	/*                                                                     ------ icons ------
	   name,  monitor,  pinned,  layout,  mfact,  nmaster,  nstack,  gaps, def,   vac,  occ,  */
	{  "1",   -1,       0,       0,       -1,    -1,       -1,      -1,    "𝟣",   "",   "𝟭", },
	{  "2",   -1,       0,       9,       .80,   -1,       -1,      -1,    "𝟤",   "",   "𝟮", },
	...
};
```

Quotation forthcoming

### mfact

```c
static const float mfact = 0.50;  /* factor of master area size [0.05..0.95] */
```

### nmaster

```c
static const int nmaster = 1;  /* number of clients in master area */
```

### nstack

```c
static const int nstack = 0;  /* number of clients in primary stack area */
```

### enablegaps

```c
static const int enablegaps = 1;  /* whether gaps are enabled by default or not */
```

### layouts

```c
/* layout(s) */
static const Layout layouts[] = {
	/* symbol     arrange function, { nmaster, nstack, layout, master axis, stack axis, secondary stack axis, symbol func } */
	{ "[]=",      flextile,         { -1, -1, SPLIT_VERTICAL, TOP_TO_BOTTOM, TOP_TO_BOTTOM, 0, NULL } }, // default tile layout
	{ "|||",      flextile,         { -1, -1, NO_SPLIT, LEFT_TO_RIGHT, LEFT_TO_RIGHT, 0, NULL } }, // columns
	{ "===",      flextile,         { -1, -1, NO_SPLIT, TOP_TO_BOTTOM, TOP_TO_BOTTOM, 0, NULL } }, // rows
	{ "[M]",      flextile,         { -1, -1, NO_SPLIT, MONOCLE, MONOCLE, 0, NULL } }, // monocle
	{ "||=",      flextile,         { -1, -1, SPLIT_VERTICAL, LEFT_TO_RIGHT, TOP_TO_BOTTOM, 0, NULL } }, // columns (col) layout
	{ ">M>",      flextile,         { -1, -1, FLOATING_MASTER, LEFT_TO_RIGHT, LEFT_TO_RIGHT, 0, NULL } }, // floating master
	{ "[D]",      flextile,         { -1, -1, SPLIT_VERTICAL, TOP_TO_BOTTOM, MONOCLE, 0, NULL } }, // deck
	{ "TTT",      flextile,         { -1, -1, SPLIT_HORIZONTAL, LEFT_TO_RIGHT, LEFT_TO_RIGHT, 0, NULL } }, // bstack
	{ "===",      flextile,         { -1, -1, SPLIT_HORIZONTAL, LEFT_TO_RIGHT, TOP_TO_BOTTOM, 0, NULL } }, // bstackhoriz
	{ "==#",      flextile,         { -1, -1, SPLIT_HORIZONTAL, TOP_TO_BOTTOM, GAPPLESSGRID_CFACTS, 0, NULL } }, // bstackgrid
	{ "|M|",      flextile,         { -1, -1, SPLIT_CENTERED_VERTICAL, LEFT_TO_RIGHT, TOP_TO_BOTTOM, TOP_TO_BOTTOM, NULL } }, // centeredmaster
	{ "-M-",      flextile,         { -1, -1, SPLIT_CENTERED_HORIZONTAL, TOP_TO_BOTTOM, LEFT_TO_RIGHT, LEFT_TO_RIGHT, NULL } }, // centeredmaster horiz
	{ ":::",      flextile,         { -1, -1, NO_SPLIT, GAPPLESSGRID_CFACTS, GAPPLESSGRID_CFACTS, 0, NULL } }, // gappless grid
	{ "[\\]",     flextile,         { -1, -1, NO_SPLIT, DWINDLE_CFACTS, DWINDLE_CFACTS, 0, NULL } }, // fibonacci dwindle
	{ "(@)",      flextile,         { -1, -1, NO_SPLIT, SPIRAL_CFACTS, SPIRAL_CFACTS, 0, NULL } }, // fibonacci spiral
	{ "[T]",      flextile,         { -1, -1, SPLIT_VERTICAL, LEFT_TO_RIGHT, TATAMI_CFACTS, 0, NULL } }, // tatami mats
 	{ "><>",      NULL,             {0} },    /* no layout function means floating behavior */
	{ NULL,       NULL,             {0} },    /* end of layouts marker for cyclelayouts */
};
```

### macros

```c
#define Shift ShiftMask
#define Ctrl ControlMask
#define Alt Mod1Mask
#define AltGr Mod3Mask
#define Super Mod4Mask
#define ShiftGr Mod5Mask
```

### MODKEY

```c
/* key definitions */
#define MODKEY Super
```

### SCRATCHKEYS

```c
#define SCRATCHKEYS(KEY,CMD) \
	{ KeyPress,   MODKEY,                      KEY,      togglescratch,     {.v = CMD } }, \
	{ KeyPress,   MODKEY|Ctrl,                 KEY,      setscratch,        {.v = CMD } }, \
	{ KeyPress,   MODKEY|Ctrl|Shift,           KEY,      removescratch,     {.v = CMD } }, \
```

### WSKEYS

```c
#define WSKEYS(KEY,NAME) \
	{ KeyPress,   MODKEY,                      KEY,      comboviewwsbyname, {.v = NAME} }, \
	{ KeyPress,   MODKEY|Shift,                KEY,      movetowsbyname,    {.v = NAME} }, \
	{ KeyPress,   MODKEY|Ctrl|Shift,           KEY,      movealltowsbyname, {.v = NAME} }, \
	{ KeyPress,   MODKEY|Ctrl,                 KEY,      swapwsbyname,      {.v = NAME} }, \
	{ KeyPress,   MODKEY|Alt,                  KEY,      enablewsbyname,    {.v = NAME} }, \
```

### STACKKEYS

```c
#define STACKKEYS(MOD,ACTION) \
	{ KeyPress,   MOD, XK_j, ACTION, {.i = INC(+1) } }, \
	{ KeyPress,   MOD, XK_k, ACTION, {.i = INC(-1) } }, \
	{ KeyPress,   MOD, XK_s, ACTION, {.i = PREVSEL } }, \
	{ KeyPress,   MOD, XK_w, ACTION, {.i = 0 } }, \
	{ KeyPress,   MOD, XK_e, ACTION, {.i = 1 } }, \
	{ KeyPress,   MOD, XK_a, ACTION, {.i = 2 } }, \
	{ KeyPress,   MOD, XK_z, ACTION, {.i = -1 } },
```

### commands

```c
/* Scratch/Spawn commands:        NULL (scratchkey), command, argument, argument, ..., NULL */
static const char *termcmd[]  = { NULL, "st", NULL };
static const char *dmenucmd[] = {
	NULL,
	"dmenu_run",
	"-fn", dmenufont,
	"-nb", normbgcolor,
	"-nf", normfgcolor,
	"-sb", selbgcolor,
	"-sf", selfgcolor,
	NULL
};
```

### scratchpad commands

```c
static const char *spcmd1[] = {"w", "st", "-n", "spterm (w)", "-g", "120x34", NULL };
static const char *spcmd2[] = {"e", "st", "-n", "spterm (e)", "-g", "120x34", NULL };
static const char *spcmd3[] = {"r", "st", "-n", "spfm (r)", "-g", "144x41", "-e", "ranger", NULL };
```

### statusclickcmd

```c
static const char *statusclickcmd[] = { NULL, "/path/to/statusclick", NULL };
```

### keys

```c
static Key keys[] = {
	/* type       modifier                      key              function                argument */
	{ KeyPress,   MODKEY,                       XK_d,            spawn,                  {.v = dmenucmd } }, // spawn dmenu for launching other programs
	{ KeyPress,   MODKEY,                       XK_Return,       spawn,                  {.v = termcmd } }, // spawn a terminal
	{ KeyPress,   MODKEY|Shift,                 XK_Return,       riospawn,               {.v = termcmd } }, // draw/spawn a terminal
	{ KeyPress,   MODKEY,                       XK_b,            togglebar,              {0} }, // toggles the display of the bar(s) on the current monitor

	SCRATCHKEYS(                    XK_w,                                    spcmd1)
	SCRATCHKEYS(                    XK_e,                                    spcmd2)
	SCRATCHKEYS(                    XK_r,                                    spcmd3)

	WSKEYS(                         XK_1,                                    "1")
	WSKEYS(                         XK_2,                                    "2")
	WSKEYS(                         XK_3,                                    "3")
	WSKEYS(                         XK_4,                                    "4")
	WSKEYS(                         XK_5,                                    "5")
	WSKEYS(                         XK_6,                                    "6")
	WSKEYS(                         XK_7,                                    "7")
	WSKEYS(                         XK_8,                                    "8")
	WSKEYS(                         XK_9,                                    "9")
};
```

### buttons

```c
/* button definitions */
/* click can be ClkButton, ClkWorkspaceBar, ClkLtSymbol, ClkStatusText, ClkWinTitle, ClkClientWin, or ClkRootWin */
static Button buttons[] = {
	/* click                     event mask               button          function          argument */
	{ ClkLtSymbol,               0,                       Button1,        setlayout,        {0} }, // toggles between current and previous layout
	{ ClkLtSymbol,               0,                       Button4,        cyclelayout,      {.i = +1 } }, // cycle through the available layouts
	...
};
```

### ipcsockpath

```c
static const char *ipcsockpath = "/tmp/dusk.sock";
```

### ipccommands

```c
static IPCCommand ipccommands[] = {
	IPCCOMMANDS( customlayout, 8, ARG_TYPE_SINT, ARG_TYPE_STR, ARG_TYPE_SINT, ARG_TYPE_SINT, ARG_TYPE_SINT, ARG_TYPE_SINT, ARG_TYPE_SINT, ARG_TYPE_SINT ),
	IPCCOMMAND( changeopacity, ARG_TYPE_FLOAT ),
	IPCCOMMAND( clienttomon, ARG_TYPE_SINT ),
	...
};

```