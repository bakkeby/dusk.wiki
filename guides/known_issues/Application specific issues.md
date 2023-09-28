This is a list of issues that are application specific in relation to tiling window managers. This
includes known issues for dwm which may or may not be an issue in dusk.

## Alacritty

When moving an alacritty window from one screen to another and the DPI between the screens differ
then the window may change size when the midpoint of the window crosses the border.

WINIT_X11_SCALE_FACTOR

Ref.
- https://github.com/alacritty/alacritty/issues/2030
- https://github.com/rust-windowing/winit/issues/791


## Team Fortress 2 (TF2)

The game loses fullscreen when switching to another tag / workspace and reverts to windowed mode.

One solution for this is to add the following to the launch options:

```
SDL_VIDEO_MINIMIZE_ON_FOCUS_LOSS=0 %command% -full -noborder <other launch options>
```

This sets the `SDL_VIDEO_MINIMIZE_ON_FOCUS_LOSS` environment variable to 0 before starting the game.

The [losefullscreen](https://github.com/bakkeby/patches/wiki/losefullscreen) patch for dwm may also
be a source of interference.

Ref.
- https://www.reddit.com/r/suckless/comments/tx8mli/dwm_question_about_fullscreen_games/
- https://github.com/ValveSoftware/steam-for-linux/issues/786


---

Back to [Guides](Guides).
