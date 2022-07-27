The `Xresources` functionality enables loading of colours from the X resources dotfile (typically
located at `~/.Xresources`).

This allows for colours for the bar and window borders to be changed without the need to recompile
or restart the window manager.

The resource string for each colour scheme is defined as part of the `colors` array in the
configuration file, e.g.:

```c
static char *colors[SchemeLast][ColCount] = {
   /*                       fg         bg         border     resource prefix */
   [SchemeNorm]         = { "#BE89AE", "#180A13", "#444444", "norm" },
   [SchemeSel]          = { "#FFF7D4", "#440000", "#440000", "sel" },
   [SchemeTitleNorm]    = { "#C6BDBD", "#180A13", "#180A13", "titlenorm" },
   [SchemeTitleSel]     = { "#FFF7D4", "#440000", "#440000", "titlesel" },
   ...
};
```

The Xresource name will be on the form of `dusk.<resource prefix>(fg|bg|border)color`.

Taking the "titlenorm" prefix from the `SchemeTitleNorm` scheme as an example, this will lead to
the following resource strings for the foreground, background and border colours:
   - dusk.titlenorm.fg.color
   - dusk.titlenorm.bg.color
   - dusk.titlenorm.border.color

Here is a list of the resources read, what colour scheme they belong to and whether they affect the
foreground, background or border colours. The resources have a `dusk.` prefix.


| Colour Scheme                            | dusk.\<foreground\>       | dusk.\<background\>       | dusk.\<border\>           |
|------------------------------------------|---------------------------|---------------------------|---------------------------|
| [SchemeNorm](SchemeNorm)                 | norm.fg.color             | norm.bg.color             | norm.border.color         |
| [SchemeSel](SchemeSel)                   | sel.fg.color              | sel.bg.color              | sel.border.color          |
| [SchemeTitleNorm](SchemeTitleNorm)       | titlenorm.fg.color        | titlenorm.bg.color        | titlenorm.border.color    |
| [SchemeTitleSel](SchemeTitleSel)         | titlesel.fg.color         | titlesel.bg.color         | titlesel.border.color     |
| [SchemeWsNorm](SchemeWsNorm)             | wsnorm.fg.color           | wsnorm.bg.color           |                           |
| [SchemeWsVisible](SchemeWsVisible)       | wsvis.fg.color            | wsvis.bg.color            |                           |
| [SchemeWsSel](SchemeWsSel)               | wssel.fg.color            | wssel.bg.color            |                           |
| [SchemeWsOcc](SchemeWsOcc)               | wsocc.fg.color            | wsocc.bg.color            |                           |
| [SchemeHidNorm](SchemeHidNorm)           | hidnorm.fg.color          | hidnorm.bg.color          | hidnorm.border.color      |
| [SchemeHidSel](SchemeHidSel)             | hidsel.fg.color           | hidsel.bg.color           | hidsel.border.color       |
| [SchemeUrg](SchemeUrg)                   | urg.fg.color              | urg.bg.color              | urg.border.color          |
| [SchemeMarked](SchemeMarked)             | marked.fg.color           | marked.bg.color           | marked.border.color       |
| [SchemeScratchNorm](SchemeScratchNorm)   | scratchnorm.fg.color      | scratchnorm.bg.color      | scratchnorm.border.color  |
| [SchemeScratchSel](SchemeScratchSel)     | scratchsel.fg.color       | scratchsel.bg.color       | scratchsel.border.color   |
| [SchemeFlexInaTTB](SchemeFlexInaTTB)     | norm.TTB.fg.color         | norm.TTB.bg.color         | norm.TTB.border.color     |
| [SchemeFlexInaLTR](SchemeFlexInaLTR)     | norm.LTR.fg.color         | norm.LTR.bg.color         | norm.LTR.border.color     |
| [SchemeFlexInaMONO](SchemeFlexInaMONO)   | norm.MONO.fg.color        | norm.MONO.bg.color        | norm.MONO.border.color    |
| [SchemeFlexInaGRID](SchemeFlexInaGRID)   | norm.GRID.fg.color        | norm.GRID.bg.color        | norm.GRID.border.color    |
| [SchemeFlexInaGRIDC](SchemeFlexInaGRIDC) | norm.GRIDC.fg.color       | norm.GRIDC.bg.color       | norm.GRIDC.border.color   |
| [SchemeFlexInaGRD1](SchemeFlexInaGRD1)   | norm.GRD1.fg.color        | norm.GRD1.bg.color        | norm.GRD1.border.color    |
| [SchemeFlexInaGRD2](SchemeFlexInaGRD2)   | norm.GRD2.fg.color        | norm.GRD2.bg.color        | norm.GRD2.border.color    |
| [SchemeFlexInaGRDM](SchemeFlexInaGRDM)   | norm.GRDM.fg.color        | norm.GRDM.bg.color        | norm.GRDM.border.color    |
| [SchemeFlexInaHGRD](SchemeFlexInaHGRD)   | norm.HGRD.fg.color        | norm.HGRD.bg.color        | norm.HGRD.border.color    |
| [SchemeFlexInaDWDL](SchemeFlexInaDWDL)   | norm.DWDL.fg.color        | norm.DWDL.bg.color        | norm.DWDL.border.color    |
| [SchemeFlexInaDWDLC](SchemeFlexInaDWDLC) | norm.DWDLC.fg.color       | norm.DWDLC.bg.color       | norm.DWDLC.border.color   |
| [SchemeFlexInaSPRL](SchemeFlexInaSPRL)   | norm.SPRL.fg.color        | norm.SPRL.bg.color        | norm.SPRL.border.color    |
| [SchemeFlexInaSPRLC](SchemeFlexInaSPRLC) | norm.SPRLC.fg.color       | norm.SPRLC.bg.color       | norm.SPRLC.border.color   |
| [SchemeFlexInaTTMI](SchemeFlexInaTTMI)   | norm.TTMI.fg.color        | norm.TTMI.bg.color        | norm.TTMI.border.color    |
| [SchemeFlexInaTTMIC](SchemeFlexInaTTMIC) | norm.TTMIC.fg.color       | norm.TTMIC.bg.color       | norm.TTMIC.border.color   |
| [SchemeFlexInaFloat](SchemeFlexInaFloat) | norm.float.fg.color       | norm.float.bg.color       | norm.float.border.color   |
| [SchemeFlexActTTB](SchemeFlexActTTB)     | act.TTB.fg.color          | act.TTB.bg.color          | act.TTB.border.color      |
| [SchemeFlexActLTR](SchemeFlexActLTR)     | act.LTR.fg.color          | act.LTR.bg.color          | act.LTR.border.color      |
| [SchemeFlexActMONO](SchemeFlexActMONO)   | act.MONO.fg.color         | act.MONO.bg.color         | act.MONO.border.color     |
| [SchemeFlexActGRID](SchemeFlexActGRID)   | act.GRID.fg.color         | act.GRID.bg.color         | act.GRID.border.color     |
| [SchemeFlexActGRIDC](SchemeFlexActGRIDC) | act.GRIDC.fg.color        | act.GRIDC.bg.color        | act.GRIDC.border.color    |
| [SchemeFlexActGRD1](SchemeFlexActGRD1)   | act.GRD1.fg.color         | act.GRD1.bg.color         | act.GRD1.border.color     |
| [SchemeFlexActGRD2](SchemeFlexActGRD2)   | act.GRD2.fg.color         | act.GRD2.bg.color         | act.GRD2.border.color     |
| [SchemeFlexActGRDM](SchemeFlexActGRDM)   | act.GRDM.fg.color         | act.GRDM.bg.color         | act.GRDM.border.color     |
| [SchemeFlexActHGRD](SchemeFlexActHGRD)   | act.HGRD.fg.color         | act.HGRD.bg.color         | act.HGRD.border.color     |
| [SchemeFlexActDWDL](SchemeFlexActDWDL)   | act.DWDL.fg.color         | act.DWDL.bg.color         | act.DWDL.border.color     |
| [SchemeFlexActDWDLC](SchemeFlexActDWDLC) | act.DWDLC.fg.color        | act.DWDLC.bg.color        | act.DWDLC.border.color    |
| [SchemeFlexActSPRL](SchemeFlexActSPRL)   | act.SPRL.fg.color         | act.SPRL.bg.color         | act.SPRL.border.color     |
| [SchemeFlexActSPRLC](SchemeFlexActSPRLC) | act.SPRLC.fg.color        | act.SPRLC.bg.color        | act.SPRLC.border.color    |
| [SchemeFlexActTTMI](SchemeFlexActTTMI)   | act.TTMI.fg.color         | act.TTMI.bg.color         | act.TTMI.border.color     |
| [SchemeFlexActTTMIC](SchemeFlexActTTMIC) | act.TTMIC.fg.color        | act.TTMIC.bg.color        | act.TTMIC.border.color    |
| [SchemeFlexActFloat](SchemeFlexActFloat) | act.float.fg.color        | act.float.bg.color        | act.float.border.color    |
| [SchemeFlexSelTTB](SchemeFlexSelTTB)     | sel.TTB.fg.color          | sel.TTB.bg.color          | sel.TTB.border.color      |
| [SchemeFlexSelLTR](SchemeFlexSelLTR)     | sel.LTR.fg.color          | sel.LTR.bg.color          | sel.LTR.border.color      |
| [SchemeFlexSelMONO](SchemeFlexSelMONO)   | sel.MONO.fg.color         | sel.MONO.bg.color         | sel.MONO.border.color     |
| [SchemeFlexSelGRID](SchemeFlexSelGRID)   | sel.GRID.fg.color         | sel.GRID.bg.color         | sel.GRID.border.color     |
| [SchemeFlexSelGRIDC](SchemeFlexSelGRIDC) | sel.GRIDC.fg.color        | sel.GRIDC.bg.color        | sel.GRIDC.border.color    |
| [SchemeFlexSelGRD1](SchemeFlexSelGRD1)   | sel.GRD1.fg.color         | sel.GRD1.bg.color         | sel.GRD1.border.color     |
| [SchemeFlexSelGRD2](SchemeFlexSelGRD2)   | sel.GRD2.fg.color         | sel.GRD2.bg.color         | sel.GRD2.border.color     |
| [SchemeFlexSelGRDM](SchemeFlexSelGRDM)   | sel.GRDM.fg.color         | sel.GRDM.bg.color         | sel.GRDM.border.color     |
| [SchemeFlexSelHGRD](SchemeFlexSelHGRD)   | sel.HGRD.fg.color         | sel.HGRD.bg.color         | sel.HGRD.border.color     |
| [SchemeFlexSelDWDL](SchemeFlexSelDWDL)   | sel.DWDL.fg.color         | sel.DWDL.bg.color         | sel.DWDL.border.color     |
| [SchemeFlexSelDWDLC](SchemeFlexSelDWDLC) | sel.DWDLC.fg.color        | sel.DWDLC.bg.color        | sel.DWDLC.border.color    |
| [SchemeFlexSelSPRL](SchemeFlexSelSPRL)   | sel.SPRL.fg.color         | sel.SPRL.bg.color         | sel.SPRL.border.color     |
| [SchemeFlexSelSPRLC](SchemeFlexSelSPRLC) | sel.SPRLC.fg.color        | sel.SPRLC.bg.color        | sel.SPRLC.border.color    |
| [SchemeFlexSelTTMI](SchemeFlexSelTTMI)   | sel.TTMI.fg.color         | sel.TTMI.bg.color         | sel.TTMI.border.color     |
| [SchemeFlexSelTTMIC](SchemeFlexSelTTMIC) | sel.TTMIC.fg.color        | sel.TTMIC.bg.color        | sel.TTMIC.border.color    |
| [SchemeFlexSelFloat](SchemeFlexSelFloat) | sel.float.fg.color        | sel.float.bg.color        | sel.float.border.color    |

Transparency can also be controlled via Xresources either via #RGBA value or via separate properties
that end with .alpha where the value is between 0 and 255, e.g.
   - `dusk.sel.TTB.bg.alpha` or
   - `dusk.*.bg.alpha: 180`

Additionally basic terminal colors are read and used by the [status2d](status2d) functionality when
the `C` or `B` markup symbols are used.

Here is the list of resources read and their corresponding status2d markup:

| dusk.\<terminal color\> | set foreground   | set background  |
|-------------------------|------------------|-----------------|
| color0                  | ^C0^             | ^B0^            |
| color1                  | ^C1^             | ^B1^            |
| color2                  | ^C2^             | ^B2^            |
| color3                  | ^C3^             | ^B3^            |
| color4                  | ^C4^             | ^B4^            |
| color5                  | ^C5^             | ^B5^            |
| color6                  | ^C6^             | ^B6^            |
| color7                  | ^C7^             | ^B7^            |
| color8                  | ^C8^             | ^B8^            |
| color9                  | ^C9^             | ^B9^            |
| color10                 | ^C10^            | ^B10^           |
| color11                 | ^C11^            | ^B11^           |
| color12                 | ^C12^            | ^B12^           |
| color13                 | ^C13^            | ^B13^           |
| color14                 | ^C14^            | ^B14^           |
| color15                 | ^C15^            | ^B15^           |

There are also four colours used to control the look and feel of dmenu and these are:

| dmenu                | foreground          | background          |
|----------------------|---------------------|---------------------|
| normal colors        | dmenu.norm.fg.color | dmenu.norm.bg.color |
| selected colors      | dmenu.sel.fg.color  | dmenu.sel.bg.color  |

These will update the variables of the same name that are defined in the
[config](Configuration#dmenu_colours) and used in the [dmenucmd](Configuration#commands) command.

Alternatively dmenu with the Xresources patch can be used.

X resources can also be reloaded during runtime by using the [xrdb](xrdb) function.

---

The [resources](Configuration#resources) array allows the user to further customise values that
can be overridden using X resources.

```c
/* Xresources preferences to load at startup. */
static const ResourcePref resources[] = {
   { "dmenu.norm.fg.color", STRING, &dmenunorm.fg.color },
   { "dmenu.norm.bg.color", STRING, &dmenunorm.bg.color },
   { "dmenu.sel.fg.color", STRING, &dmenusel.fg.color },
   { "dmenu.sel.bg.color", STRING, &dmenusel.bg.color },
   { "dmenu.font", STRING, &dmenufont },
};
```

Each resource preference consists of three fields; the name of the resource string to be looked up,
the type of value it is (one of `STRING`, `INTEGER` or `FLOAT`), and a reference to the variable
that is to take the value as defined by the X resource string. The destination variable must also
not be a constant.

As an example to allow the master stack factor (`mfact`) to be controlled using X resources the
`const` indicator for the variable would have to be removed.

```diff
-static const float mfact     = 0.50; /* factor of master area size [0.05..0.95] */
+static       float mfact     = 0.50; /* factor of master area size [0.05..0.95] */
```

Then an entry is added to the `resources` array:

```c
   { "mfact", FLOAT, &mfact },
```

In the .Xresources file the master stack factor can then be specified using:

```c
dusk.mfact: 0.35
```

Note that workspace rules as an example can specify the master stack factor which means that the
above would have no effect. Additionally some workspace settings are persisted across seamless
restarts. This means that while X resource values are read and set on the initial startup any
subsequent changes to .Xresources may not have any effect using [xrdb](xrdb) or when restarting.

---

### Example setup

Note that you can use `#include` in your .Xresources file which will make it easier to maintain
if you are using more than one theme, e.g.

```c
#include "/path/to/theme.txt"
```

#### Nord theme

[![dusk_nord_theme.jpg](features/functionality/Xresources/dusk_nord_theme.jpg)](https://github.com/bakkeby/dusk.resources/blob/master/themes/dusk.xresources.nord_theme.txt)

#### Gruvbox theme

[![dusk_gruvbox_theme.jpg](features/functionality/Xresources/dusk_gruvbox_theme.jpg)](https://github.com/bakkeby/dusk.resources/blob/master/themes/dusk.xresources.gruvbox_theme.txt)

#### Dracula theme

[![dusk_dracula_theme.jpg](features/functionality/Xresources/dusk_dracula_theme.jpg)](https://github.com/bakkeby/dusk.resources/blob/master/themes/dusk.xresources.dracula_theme.txt)

#### dwm theme

[![dusk_dwm_theme.jpg](features/functionality/Xresources/dusk_dwm_theme.jpg)](https://github.com/bakkeby/dusk.resources/blob/master/themes/dusk.xresources.dwm_theme.txt)

#### Fjord theme

[![dusk_fjord_theme.jpg](features/functionality/Xresources/dusk_fjord_theme.jpg)](https://github.com/bakkeby/dusk.resources/blob/master/themes/dusk.xresources.fjord_theme.txt)

#### One dark theme

[![dusk_one_dark_theme.jpg](features/functionality/Xresources/dusk_one_dark_theme.jpg)](https://github.com/bakkeby/dusk.resources/blob/master/themes/dusk.xresources.one_dark_theme.txt)


The above themes are available via:
   - https://github.com/bakkeby/dusk.resources/tree/master/themes

---

For general information about Xresources refer to:
   - https://wiki.archlinux.org/title/X_resources

Back to [Functionality](Functionality).
