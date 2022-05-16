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
   - dusk.titlenormfgcolor
   - dusk.titlenormbgcolor
   - dusk.titlenormbordercolor

Here is a list of the resources read, what colour scheme they belong to and whether they affect the
foreground, background or border colours. The resources have a `dusk.` prefix.


| Colour Scheme                            | dusk.\<foreground\>    | dusk.\<background\>    | dusk.\<border\>        |
|------------------------------------------|------------------------|------------------------|------------------------|
| [SchemeNorm](SchemeNorm)                 | normfgcolor            | normbgcolor            | normbordercolor        |
| [SchemeSel](SchemeSel)                   | selfgcolor             | selbgcolor             | selbordercolor         |
| [SchemeTitleNorm](SchemeTitleNorm)       | titlenormfgcolor       | titlenormbgcolor       | titlenormbordercolor   |
| [SchemeTitleSel](SchemeTitleSel)         | titleselfgcolor        | titleselbgcolor        | titleselbordercolor    |
| [SchemeWsNorm](SchemeWsNorm)             | wsnormfgcolor          | wsnormbgcolor          |                        |
| [SchemeWsVisible](SchemeWsVisible)       | wsvisfgcolor           | wsvisbgcolor           |                        |
| [SchemeWsSel](SchemeWsSel)               | wsselfgcolor           | wsselbgcolor           |                        |
| [SchemeWsOcc](SchemeWsOcc)               | wsoccfgcolor           | wsoccbgcolor           |                        |
| [SchemeHidNorm](SchemeHidNorm)           | hidnormfgcolor         | hidnormbgcolor         | hidnormbordercolor     |
| [SchemeHidSel](SchemeHidSel)             | hidselfgcolor          | hidselbgcolor          | hidselbordercolor      |
| [SchemeUrg](SchemeUrg)                   | urgfgcolor             | urgbgcolor             | urgbordercolor         |
| [SchemeMarked](SchemeMarked)             | markedfgcolor          | markedbgcolor          | markedbordercolor      |
| [SchemeScratchNorm](SchemeScratchNorm)   | scratchnormcolor       | scratchnormbgcolor     | scratchnormbordercolor |
| [SchemeScratchSel](SchemeScratchSel)     | scratchselcolor        | scratchselbgcolor      | scratchselbordercolor  |
| [SchemeFlexInaTTB](SchemeFlexInaTTB)     | normTTBfgcolor         | normTTBbgcolor         | normTTBbordercolor     |
| [SchemeFlexInaLTR](SchemeFlexInaLTR)     | normLTRfgcolor         | normLTRbgcolor         | normLTRbordercolor     |
| [SchemeFlexInaMONO](SchemeFlexInaMONO)   | normMONOfgcolor        | normMONObgcolor        | normMONObordercolor    |
| [SchemeFlexInaGRID](SchemeFlexInaGRID)   | normGRIDfgcolor        | normGRIDbgcolor        | normGRIDbordercolor    |
| [SchemeFlexInaGRIDC](SchemeFlexInaGRIDC) | normGRIDCfgcolor       | normGRIDCbgcolor       | normGRIDCbordercolor   |
| [SchemeFlexInaGRD1](SchemeFlexInaGRD1)   | normGRD1fgcolor        | normGRD1bgcolor        | normGRD1bordercolor    |
| [SchemeFlexInaGRD2](SchemeFlexInaGRD2)   | normGRD2fgcolor        | normGRD2bgcolor        | normGRD2bordercolor    |
| [SchemeFlexInaGRDM](SchemeFlexInaGRDM)   | normGRDMfgcolor        | normGRDMbgcolor        | normGRDMbordercolor    |
| [SchemeFlexInaHGRD](SchemeFlexInaHGRD)   | normHGRDfgcolor        | normHGRDbgcolor        | normHGRDbordercolor    |
| [SchemeFlexInaDWDL](SchemeFlexInaDWDL)   | normDWDLfgcolor        | normDWDLbgcolor        | normDWDLbordercolor    |
| [SchemeFlexInaDWDLC](SchemeFlexInaDWDLC) | normDWDLCfgcolor       | normDWDLCbgcolor       | normDWDLCbordercolor   |
| [SchemeFlexInaSPRL](SchemeFlexInaSPRL)   | normSPRLfgcolor        | normSPRLbgcolor        | normSPRLbordercolor    |
| [SchemeFlexInaSPRLC](SchemeFlexInaSPRLC) | normSPRLCfgcolor       | normSPRLCbgcolor       | normSPRLCbordercolor   |
| [SchemeFlexInaTTMI](SchemeFlexInaTTMI)   | normTTMIfgcolor        | normTTMIbgcolor        | normTTMIbordercolor    |
| [SchemeFlexInaTTMIC](SchemeFlexInaTTMIC) | normTTMICfgcolor       | normTTMICbgcolor       | normTTMICbordercolor   |
| [SchemeFlexInaFloat](SchemeFlexInaFloat) | normfloatfgcolor       | normfloatbgcolor       | normfloatbordercolor   |
| [SchemeFlexActTTB](SchemeFlexActTTB)     | actTTBfgcolor          | actTTBbgcolor          | actTTBbordercolor      |
| [SchemeFlexActLTR](SchemeFlexActLTR)     | actLTRfgcolor          | actLTRbgcolor          | actLTRbordercolor      |
| [SchemeFlexActMONO](SchemeFlexActMONO)   | actMONOfgcolor         | actMONObgcolor         | actMONObordercolor     |
| [SchemeFlexActGRID](SchemeFlexActGRID)   | actGRIDfgcolor         | actGRIDbgcolor         | actGRIDbordercolor     |
| [SchemeFlexActGRIDC](SchemeFlexActGRIDC) | actGRIDCfgcolor        | actGRIDCbgcolor        | actGRIDCbordercolor    |
| [SchemeFlexActGRD1](SchemeFlexActGRD1)   | actGRD1fgcolor         | actGRD1bgcolor         | actGRD1bordercolor     |
| [SchemeFlexActGRD2](SchemeFlexActGRD2)   | actGRD2fgcolor         | actGRD2bgcolor         | actGRD2bordercolor     |
| [SchemeFlexActGRDM](SchemeFlexActGRDM)   | actGRDMfgcolor         | actGRDMbgcolor         | actGRDMbordercolor     |
| [SchemeFlexActHGRD](SchemeFlexActHGRD)   | actHGRDfgcolor         | actHGRDbgcolor         | actHGRDbordercolor     |
| [SchemeFlexActDWDL](SchemeFlexActDWDL)   | actDWDLfgcolor         | actDWDLbgcolor         | actDWDLbordercolor     |
| [SchemeFlexActDWDLC](SchemeFlexActDWDLC) | actDWDLCfgcolor        | actDWDLCbgcolor        | actDWDLCbordercolor    |
| [SchemeFlexActSPRL](SchemeFlexActSPRL)   | actSPRLfgcolor         | actSPRLbgcolor         | actSPRLbordercolor     |
| [SchemeFlexActSPRLC](SchemeFlexActSPRLC) | actSPRLCfgcolor        | actSPRLCbgcolor        | actSPRLCbordercolor    |
| [SchemeFlexActTTMI](SchemeFlexActTTMI)   | actTTMIfgcolor         | actTTMIbgcolor         | actTTMIbordercolor     |
| [SchemeFlexActTTMIC](SchemeFlexActTTMIC) | actTTMICfgcolor        | actTTMICbgcolor        | actTTMICbordercolor    |
| [SchemeFlexActFloat](SchemeFlexActFloat) | actfloatfgcolor        | actfloatbgcolor        | actfloatbordercolor    |
| [SchemeFlexSelTTB](SchemeFlexSelTTB)     | selTTBfgcolor          | selTTBbgcolor          | selTTBbordercolor      |
| [SchemeFlexSelLTR](SchemeFlexSelLTR)     | selLTRfgcolor          | selLTRbgcolor          | selLTRbordercolor      |
| [SchemeFlexSelMONO](SchemeFlexSelMONO)   | selMONOfgcolor         | selMONObgcolor         | selMONObordercolor     |
| [SchemeFlexSelGRID](SchemeFlexSelGRID)   | selGRIDfgcolor         | selGRIDbgcolor         | selGRIDbordercolor     |
| [SchemeFlexSelGRIDC](SchemeFlexSelGRIDC) | selGRIDCfgcolor        | selGRIDCbgcolor        | selGRIDCbordercolor    |
| [SchemeFlexSelGRD1](SchemeFlexSelGRD1)   | selGRD1fgcolor         | selGRD1bgcolor         | selGRD1bordercolor     |
| [SchemeFlexSelGRD2](SchemeFlexSelGRD2)   | selGRD2fgcolor         | selGRD2bgcolor         | selGRD2bordercolor     |
| [SchemeFlexSelGRDM](SchemeFlexSelGRDM)   | selGRDMfgcolor         | selGRDMbgcolor         | selGRDMbordercolor     |
| [SchemeFlexSelHGRD](SchemeFlexSelHGRD)   | selHGRDfgcolor         | selHGRDbgcolor         | selHGRDbordercolor     |
| [SchemeFlexSelDWDL](SchemeFlexSelDWDL)   | selDWDLfgcolor         | selDWDLbgcolor         | selDWDLbordercolor     |
| [SchemeFlexSelDWDLC](SchemeFlexSelDWDLC) | selDWDLCfgcolor        | selDWDLCbgcolor        | selDWDLCbordercolor    |
| [SchemeFlexSelSPRL](SchemeFlexSelSPRL)   | selSPRLfgcolor         | selSPRLbgcolor         | selSPRLbordercolor     |
| [SchemeFlexSelSPRLC](SchemeFlexSelSPRLC) | selSPRLCfgcolor        | selSPRLCbgcolor        | selSPRLCbordercolor    |
| [SchemeFlexSelTTMI](SchemeFlexSelTTMI)   | selTTMIfgcolor         | selTTMIbgcolor         | selTTMIbordercolor     |
| [SchemeFlexSelTTMIC](SchemeFlexSelTTMIC) | selTTMICfgcolor        | selTTMICbgcolor        | selTTMICbordercolor    |
| [SchemeFlexSelFloat](SchemeFlexSelFloat) | selfloatfgcolor        | selfloatbgcolor        | selfloatbordercolor    |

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

| dmenu                | foreground       | background       |
|----------------------|------------------|------------------|
| normal colors        | dmenunormfgcolor | dmenunormbgcolor |
| selected colors      | dmenuselfgcolor  | dmenuselbgcolor  |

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
   { "dmenunormfgcolor", STRING, &dmenunormfgcolor },
   { "dmenunormbgcolor", STRING, &dmenunormbgcolor },
   { "dmenuselfgcolor", STRING, &dmenuselfgcolor },
   { "dmenuselbgcolor", STRING, &dmenuselbgcolor },
   { "dmenufont", STRING, &dmenufont },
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
