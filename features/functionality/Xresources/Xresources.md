The `Xresources` functionality enables loading of colours from the X resources dotfile (typically
located at `~/.Xresources`).

This allows for colours for the bar and window borders to be changed without the need to recompile
the window manager.

Here is a list of the resources read, what colour scheme they belong to and whether they affect the
foreground, background or border colours. The resources have a `dusk.` or `dawn.` prefix depending
on which of the two window managers is used.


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
| [SchemeFlexInaTTB](SchemeFlexInaTTB)     | normTTBfgcolor         | normTTBbgcolor         |                        |
| [SchemeFlexInaLTR](SchemeFlexInaLTR)     | normLTRfgcolor         | normLTRbgcolor         |                        |
| [SchemeFlexInaMONO](SchemeFlexInaMONO)   | normMONOfgcolor        | normMONObgcolor        |                        |
| [SchemeFlexInaGRID](SchemeFlexInaGRID)   | normGRIDfgcolor        | normGRIDbgcolor        |                        |
| [SchemeFlexInaGRIDC](SchemeFlexInaGRIDC) | normGRIDCfgcolor       | normGRIDCbgcolor       |                        |
| [SchemeFlexInaGRD1](SchemeFlexInaGRD1)   | normGRD1fgcolor        | normGRD1bgcolor        |                        |
| [SchemeFlexInaGRD2](SchemeFlexInaGRD2)   | normGRD2fgcolor        | normGRD2bgcolor        |                        |
| [SchemeFlexInaGRDM](SchemeFlexInaGRDM)   | normGRDMfgcolor        | normGRDMbgcolor        |                        |
| [SchemeFlexInaHGRD](SchemeFlexInaHGRD)   | normHGRDfgcolor        | normHGRDbgcolor        |                        |
| [SchemeFlexInaDWDL](SchemeFlexInaDWDL)   | normDWDLfgcolor        | normDWDLbgcolor        |                        |
| [SchemeFlexInaDWDLC](SchemeFlexInaDWDLC) | normDWDLCfgcolor       | normDWDLCbgcolor       |                        |
| [SchemeFlexInaSPRL](SchemeFlexInaSPRL)   | normSPRLfgcolor        | normSPRLbgcolor        |                        |
| [SchemeFlexInaSPRLC](SchemeFlexInaSPRLC) | normSPRLCfgcolor       | normSPRLCbgcolor       |                        |
| [SchemeFlexInaTTMI](SchemeFlexInaTTMI)   | normTTMIfgcolor        | normTTMIbgcolor        |                        |
| [SchemeFlexInaTTMIC](SchemeFlexInaTTMIC) | normTTMICfgcolor       | normTTMICbgcolor       |                        |
| [SchemeFlexInaFloat](SchemeFlexInaFloat) | normfloatfgcolor       | normfloatbgcolor       |                        |
| [SchemeFlexActTTB](SchemeFlexActTTB)     | actTTBfgcolor          | actTTBbgcolor          |                        |
| [SchemeFlexActLTR](SchemeFlexActLTR)     | actLTRfgcolor          | actLTRbgcolor          |                        |
| [SchemeFlexActMONO](SchemeFlexActMONO)   | actMONOfgcolor         | actMONObgcolor         |                        |
| [SchemeFlexActGRID](SchemeFlexActGRID)   | actGRIDfgcolor         | actGRIDbgcolor         |                        |
| [SchemeFlexActGRIDC](SchemeFlexActGRIDC) | actGRIDCfgcolor        | actGRIDCbgcolor        |                        |
| [SchemeFlexActGRD1](SchemeFlexActGRD1)   | actGRD1fgcolor         | actGRD1bgcolor         |                        |
| [SchemeFlexActGRD2](SchemeFlexActGRD2)   | actGRD2fgcolor         | actGRD2bgcolor         |                        |
| [SchemeFlexActGRDM](SchemeFlexActGRDM)   | actGRDMfgcolor         | actGRDMbgcolor         |                        |
| [SchemeFlexActHGRD](SchemeFlexActHGRD)   | actHGRDfgcolor         | actHGRDbgcolor         |                        |
| [SchemeFlexActDWDL](SchemeFlexActDWDL)   | actDWDLfgcolor         | actDWDLbgcolor         |                        |
| [SchemeFlexActDWDLC](SchemeFlexActDWDLC) | actDWDLCfgcolor        | actDWDLCbgcolor        |                        |
| [SchemeFlexActSPRL](SchemeFlexActSPRL)   | actSPRLfgcolor         | actSPRLbgcolor         |                        |
| [SchemeFlexActSPRLC](SchemeFlexActSPRLC) | actSPRLCfgcolor        | actSPRLCbgcolor        |                        |
| [SchemeFlexActTTMI](SchemeFlexActTTMI)   | actTTMIfgcolor         | actTTMIbgcolor         |                        |
| [SchemeFlexActTTMIC](SchemeFlexActTTMIC) | actTTMICfgcolor        | actTTMICbgcolor        |                        |
| [SchemeFlexActFloat](SchemeFlexActFloat) | actfloatfgcolor        | actfloatbgcolor        |                        |
| [SchemeFlexSelTTB](SchemeFlexSelTTB)     | selTTBfgcolor          | selTTBbgcolor          |                        |
| [SchemeFlexSelLTR](SchemeFlexSelLTR)     | selLTRfgcolor          | selLTRbgcolor          |                        |
| [SchemeFlexSelMONO](SchemeFlexSelMONO)   | selMONOfgcolor         | selMONObgcolor         |                        |
| [SchemeFlexSelGRID](SchemeFlexSelGRID)   | selGRIDfgcolor         | selGRIDbgcolor         |                        |
| [SchemeFlexSelGRIDC](SchemeFlexSelGRIDC) | selGRIDCfgcolor        | selGRIDCbgcolor        |                        |
| [SchemeFlexSelGRD1](SchemeFlexSelGRD1)   | selGRD1fgcolor         | selGRD1bgcolor         |                        |
| [SchemeFlexSelGRD2](SchemeFlexSelGRD2)   | selGRD2fgcolor         | selGRD2bgcolor         |                        |
| [SchemeFlexSelGRDM](SchemeFlexSelGRDM)   | selGRDMfgcolor         | selGRDMbgcolor         |                        |
| [SchemeFlexSelHGRD](SchemeFlexSelHGRD)   | selHGRDfgcolor         | selHGRDbgcolor         |                        |
| [SchemeFlexSelDWDL](SchemeFlexSelDWDL)   | selDWDLfgcolor         | selDWDLbgcolor         |                        |
| [SchemeFlexSelDWDLC](SchemeFlexSelDWDLC) | selDWDLCfgcolor        | selDWDLCbgcolor        |                        |
| [SchemeFlexSelSPRL](SchemeFlexSelSPRL)   | selSPRLfgcolor         | selSPRLbgcolor         |                        |
| [SchemeFlexSelSPRLC](SchemeFlexSelSPRLC) | selSPRLCfgcolor        | selSPRLCbgcolor        |                        |
| [SchemeFlexSelTTMI](SchemeFlexSelTTMI)   | selTTMIfgcolor         | selTTMIbgcolor         |                        |
| [SchemeFlexSelTTMIC](SchemeFlexSelTTMIC) | selTTMICfgcolor        | selTTMICbgcolor        |                        |
| [SchemeFlexSelFloat](SchemeFlexSelFloat) | selfloatfgcolor        | selfloatbgcolor        |                        |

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

X resources can also be reloaded during runtime by using the [xrdb](xrdb) function.

---

### Example setup

Note that you can use `#include` in your .Xresources file which will make it easier to maintain
if you are using more than one theme, e.g.

```c
#include "/path/to/theme.txt"
```

#### Nord theme

[![dusk_nord_theme.jpg](features/functionality/Xresources/dusk_nord_theme.jpg)](https://gist.github.com/bakkeby/2a6359ab18ca3141da371bad82a6345a)

#### Gruvbox theme

[![dusk_gruvbox_theme.jpg](features/functionality/Xresources/dusk_gruvbox_theme.jpg)](https://gist.github.com/bakkeby/36990dc4d02a3b30a66e09bab815f2be)

#### Dracula theme

[![dusk_dracula_theme.jpg](features/functionality/Xresources/dusk_dracula_theme.jpg)](https://gist.github.com/bakkeby/dc8ab85a76bd7629e39195f7470fa56e)

#### dwm theme

[![dusk_dwm_theme.jpg](features/functionality/Xresources/dusk_dwm_theme.jpg)](https://gist.github.com/bakkeby/63eaec4652a302efb0eeff709c220b15)


---

For general information about Xresources refer to:
   - https://wiki.archlinux.org/title/X_resources

Back to [Functionality](Functionality).
