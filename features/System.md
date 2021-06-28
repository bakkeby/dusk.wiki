Quotation forthcoming

### Startup

autostart

### Launcher

dmenu, rofi

### Screen Locking

slock, xautolock

```sh
if [ $(command -v slock) ] && [ $(command -v xautolock) ]; then
    xautolock -time 10 -locker slock &
fi
```

### Compositor

picom, xcompmgr

### Shutdown

dusk comes with a few system functions to log out of or to restart the window manager.

| Function           | Description                            |
|--------------------|----------------------------------------|
| [restart](restart) | Seamlessly restarts the window manager |
| [quit](quit)       | Exits the window manager               |

Back to [Functions](Functions)
