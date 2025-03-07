The client decoration menu is a menu that pops up embedded within the currently focused window.

The menu options are focused on client operations that can be applied through dusk, for example to close, toggling the floating state or making it fullscreen.

Here is an example window:

![terminal_blank.jpg](guides/tips/client_decoration_menu/terminal_blank.jpg)

and here is the same window with the client menu active:

![terminal_menu.jpg](guides/tips/client_decoration_menu/terminal_menu.jpg)

The "Toggle flags" option can be used to inspect what [client flags](Flags) are currently set for the window.

![terminal_flags.jpg](guides/tips/client_decoration_menu/terminal_flags.jpg)

Flags can be set or removed here, but they may not necessarily have the desired or immediate effect. Flags are generally set using [client rules](Client_Rules) and setting them manually like this is mostly for debugging purposes.

# Setup

Dependencies:
   - [dmenu](https://github.com/bakkeby/dmenu)
   - [xdotool](https://github.com/jordansissel/xdotool)
   - [jq](https://jqlang.org/)

To set this up you will need:
   - [client_decoration_menu.sh](https://gist.github.com/bakkeby/b4e283e206e2cefc949f121bd7beae0e)
   - a keybinding set up e.g. via dusk or sxhkd

Example sxhkd keybinding:

```
super + apostrophe
    ~/bin/client_decoration_menu.sh
```

Example dusk keybinding:

```c
{ KeyPress, Super, XK_apostrophe, spawn, CMD("~/bin/client_decoration_menu.sh") }, // spawn client menu
```

Also see [[Client context menu]].

---

Back to [[Other scripts and life hacks]].
