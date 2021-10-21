The `Xresources` functionality enables loading of colours from the X resources dotfile (typically
located at `~/.Xresources`).

This allows for colours for the bar and window borders to be changed without the need to recompile
the window manager.

Here is a list of the resources read, what colour scheme they belong to and whether they affect the
foreground, background or border colours. The resources have a `dusk.` or `dawn.` prefix depending
on which of the two window managers is used.


| Colour Scheme          | dusk.\<foreground\>    | dusk.\<background\>    | dusk.\<border\>        |
|------------------------|------------------------|------------------------|------------------------|
| SchemeNorm             | normfgcolor            | normbgcolor            | normbordercolor        |
| SchemeSel              | selfgcolor             | selbgcolor             | selbordercolor         |
| SchemeTitleNorm        | titlenormfgcolor       | titlenormbgcolor       | titlenormbordercolor   |
| SchemeTitleSel         | titleselfgcolor        | titleselbgcolor        | titleselbordercolor    |
| SchemeWsNorm           | wsnormfgcolor          | wsnormbgcolor          |                        |
| SchemeWsVisible        | wsvisfgcolor           | wsvisbgcolor           |                        |
| SchemeWsSel            | wsselfgcolor           | wsselbgcolor           |                        |
| SchemeWsOcc            | wsoccfgcolor           | wsoccbgcolor           |                        |
| SchemeHidNorm          | hidnormfgcolor         | hidnormbgcolor         | hidnormbordercolor     |
| SchemeHidSel           | hidselfgcolor          | hidselbgcolor          | hidselbordercolor      |
| SchemeUrg              | urgfgcolor             | urgbgcolor             | urgbordercolor         |
| SchemeMarked           | markedfgcolor          | markedbgcolor          | markedbordercolor      |
| SchemeScratchNorm      | scratchnormcolor       | scratchnormbgcolor     | scratchnormbordercolor |
| SchemeScratchSel       | scratchselcolor        | scratchselbgcolor      | scratchselbordercolor  |
| SchemeFlexActTTB       |                        | normTTBbgcolor         |                        |
| SchemeFlexActLTR       |                        | normLTRbgcolor         |                        |
| SchemeFlexActMONO      |                        | normMONObgcolor        |                        |
| SchemeFlexActGRID      |                        | normGRIDbgcolor        |                        |
| SchemeFlexActGRIDC     |                        | normGRIDCbgcolor       |                        |
| SchemeFlexActGRD1      |                        | normGRD1bgcolor        |                        |
| SchemeFlexActGRD2      |                        | normGRD2bgcolor        |                        |
| SchemeFlexActGRDM      |                        | normGRDMbgcolor        |                        |
| SchemeFlexActHGRD      |                        | normHGRDbgcolor        |                        |
| SchemeFlexActDWDL      |                        | normDWDLbgcolor        |                        |
| SchemeFlexActDWDLC     |                        | normDWDLCbgcolor       |                        |
| SchemeFlexActSPRL      |                        | normSPRLbgcolor        |                        |
| SchemeFlexActSPRLC     |                        | normSPRLCbgcolor       |                        |
| SchemeFlexActTTMI      |                        | normTTMIbgcolor        |                        |
| SchemeFlexActTTMIC     |                        | normTTMICbgcolor       |                        |
| SchemeFlexActFloat     |                        | normfloatbgcolor       |                        |
| SchemeFlexInaTTB       |                        | actTTBbgcolor          |                        |
| SchemeFlexInaLTR       |                        | actLTRbgcolor          |                        |
| SchemeFlexInaMONO      |                        | actMONObgcolor         |                        |
| SchemeFlexInaGRID      |                        | actGRIDbgcolor         |                        |
| SchemeFlexInaGRIDC     |                        | actGRICDbgcolor        |                        |
| SchemeFlexInaGRD1      |                        | actGRD1bgcolor         |                        |
| SchemeFlexInaGRD2      |                        | actGRD2bgcolor         |                        |
| SchemeFlexInaGRDM      |                        | actGRDMbgcolor         |                        |
| SchemeFlexInaHGRD      |                        | actHGRDbgcolor         |                        |
| SchemeFlexInaDWDL      |                        | actDWDLbgcolor         |                        |
| SchemeFlexInaDWDLC     |                        | actDWDCLbgcolor        |                        |
| SchemeFlexInaSPRL      |                        | actSPRLbgcolor         |                        |
| SchemeFlexInaSPRLC     |                        | actSPRCLbgcolor        |                        |
| SchemeFlexInaTTMI      |                        | actTTMILbgcolor        |                        |
| SchemeFlexInaTTMIC     |                        | actTTMICLbgcolor       |                        |
| SchemeFlexInaFloat     |                        | actfloatbgcolor        |                        |
| SchemeFlexSelTTB       |                        | selTTBbgcolor          |                        |
| SchemeFlexSelLTR       |                        | selLTRbgcolor          |                        |
| SchemeFlexSelMONO      |                        | selMONObgcolor         |                        |
| SchemeFlexSelGRID      |                        | selGRIDbgcolor         |                        |
| SchemeFlexSelGRIDC     |                        | selGRICDbgcolor        |                        |
| SchemeFlexSelGRD1      |                        | selGRD1bgcolor         |                        |
| SchemeFlexSelGRD2      |                        | selGRD2bgcolor         |                        |
| SchemeFlexSelGRDM      |                        | selGRDMbgcolor         |                        |
| SchemeFlexSelHGRD      |                        | selHGRDbgcolor         |                        |
| SchemeFlexSelDWDL      |                        | selDWDLbgcolor         |                        |
| SchemeFlexSelDWDLC     |                        | selDWDCLbgcolor        |                        |
| SchemeFlexSelSPRL      |                        | selSPRLbgcolor         |                        |
| SchemeFlexSelSPRLC     |                        | selSPRCLbgcolor        |                        |
| SchemeFlexSelTTMI      |                        | selTTMILbgcolor        |                        |
| SchemeFlexSelTTMIC     |                        | selTTMICLbgcolor       |                        |
| SchemeFlexSelFloat     |                        | selfloatbgcolor        |                        |

Additionally basic terminal colors are read and used by the [status2d](status2d) functionality when
the `C` or `B` markup symbols are used.

Here is the list of resources read and their corresponding status2d markup:


| \<terminal color\> | set foreground   | set background  |
|--------------------|------------------|-----------------|
| color0             | ^C0^             | ^B0^            |
| color1             | ^C1^             | ^B1^            |
| color2             | ^C2^             | ^B2^            |
| color3             | ^C3^             | ^B3^            |
| color4             | ^C4^             | ^B4^            |
| color5             | ^C5^             | ^B5^            |
| color6             | ^C6^             | ^B6^            |
| color7             | ^C7^             | ^B7^            |
| color8             | ^C8^             | ^B8^            |
| color9             | ^C9^             | ^B9^            |
| color10            | ^C10^            | ^B10^           |
| color11            | ^C11^            | ^B11^           |
| color12            | ^C12^            | ^B12^           |
| color13            | ^C13^            | ^B13^           |
| color14            | ^C14^            | ^B14^           |
| color15            | ^C15^            | ^B15^           |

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
