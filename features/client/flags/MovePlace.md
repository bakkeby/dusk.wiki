`MovePlace` is an internal flag temporarily used to indicate that the [placemouse](placemouse)
feature is active.

The flag prevents the client window from being resized while feature is used. Any calls to resize
while the `MovePlace` flag is set will result in a [NeedResize](NeedResize) flag being set.

Due to the above setting this flag manually via client [rules](Client_Rules) will result in display
issues.

Back to [Features](Features) > [Flags](Flags).
