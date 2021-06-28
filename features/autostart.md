It can be desirable to launch certain programs automatically alongside the window manager when it
starts up.

For this there is the `autostart` configuration option which as per the default configuration has
a simple example of starting the `st` terminal automatically when the window manager starts.

```c
static const char *const autostart[] = {
	"st", NULL,
	NULL /* terminate */
};
```

The commands from this array are executed using `execvp()` and any command line arguments must be
added as separate strings rather than a single string that contains spaces.

Here is an example of starting a compositor:

```c
static const char *const autostart[] = {
	"picom", "--experimental-backends", "--blur-method", "dual_kawase", "--blur-strength", "5", "-b", NULL,
	NULL /* terminate */
};
```

Should you need to execute shell commands then you will need to prefix them with `"sh", "-c"` (or
another shell as needed).

The window manager keeps track of the process IDs of the programs started this way and will
forcibly kill these processes when it [exits](quit) or [restarts](restart).

In theory this means that if the process were to stop while the window manager is running and
another program were to be assigned the very same process ID then that process could be erroneously
terminated when the window manager restarts. Given that process IDs are assigned sequentially on
most systems this scenario is, however, very unlikely to happen in practice.

That said some scripts are better placed in your `~/.xinitrc` file if you use `startx` to start your
window manager or in `~/.xsession` or `~/.xprofile` if you are using a login manager.

For example in a multi-monitor setup you may want to run `xrandr` to arrange the monitors *before*
the window manager starts up for a smoother experience.

Back to [Configuration](Configuration) > [System](System).
