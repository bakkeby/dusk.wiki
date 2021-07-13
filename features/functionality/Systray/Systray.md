The `Systray` functionality enables a systray in the bar.

![Systray.jpg](features/functionality/Systray/Systray.jpg)

The spacing between systray icons can be changed via the `systrayspacing` configuration item in
[config.h](Configuration#systrayspacing).

For positioning the systray on the bar refer to the [systray](systray_module) bar module.

If you are using a compositor that renders shadows then it is recommended to avoid rendering
shadows beneath the systray.

The class hint for the systray for both dusk and dawn is simply "systray" and here is an example
configuration for picom:

```c
shadow-exclude = [
  ...
  "class_g = 'systray'",
  ...
];

```

Alternatively one can also exclude shadows based on the window type like this:

```c
shadow-exclude = [
   ...
   "_NET_WM_WINDOW_TYPE@:32a *= '_NET_WM_WINDOW_TYPE_DOCK'",
   ...
];

```

The systray only supports the older xembed protocol and there is no support for the appindicator
protocol.

For a list of known issues or limitations refer to:
   - [dwm-flexipatch/discussions](https://github.com/bakkeby/dwm-flexipatch/discussions?discussions_q=label%3Asystray)

Back to [Functionality](Functionality).
