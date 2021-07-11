`MoveResize` is an internal flag temporarily used to indicate that the window is being
[moved](movemouse) or [resized](resizemouse).

The flag prevents [saved](Save_Floats) float position to be restored when the move or resize
operation results in a tiled window to snap out to become floating.

Setting this flag manually via client [rules](Client_Rules) will affect the
[togglefloating](togglefloating) feature (making it behave like it does in a bare dwm).

Back to [Features](Features) > [Flags](Flags).
