Doing a multi-head setup using other means than Xinerama may lead to XineramaQueryScreens()
returning the screens in an order that does not actually represent the actual screen layout.

This in turn may result in dwm using the "wrong" monitor in monitor related functions like
`focusmon`, `tagmon` and similar functionality.

This change sorts the list of unique screens by their origin to alleviate this problem.

It should be noted that typically the primary screen is the first one returned by
XineramaQueryScreens() and will have the monitor index 0 and the left and right monitor ending
up with 1 and 2 respectively. Under normal circumstances it should be possible to address this
by controlling what is being set by [xrandr](https://wiki.archlinux.org/title/xrandr).

If this patch is used then the leftmost monitor will be monitor number 0, the middle monitor will
be monitor 1 and the rightmost monitor will be number 2. Take this into account when setting up
client rules.

In dusk this is not enabled by default, but can be enabled by uncommenting the `SortScreens`
functionality settings in config.h.

```c
/* See util.h for options */
static unsigned long functionality = 0
...
//  |SortScreens // only applies on startup
...

```

Standalone patch can be found
[here](https://github.com/bakkeby/patches/blob/master/dwm/dwm-sortscreens-20191007-cb3f58a.diff)
and is ref. [this](https://www.mail-archive.com/hackers@suckless.org/msg09400.html) email thread.

-----

NB: if this functionality is enabled during runtime then this can potentially cause undefined
behaviour when new screens are added and removed.

-----

Back to [Functionality](Functionality).
