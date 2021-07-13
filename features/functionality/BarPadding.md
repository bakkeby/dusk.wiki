The `BarPadding` functionality adds extra space (padding) between the bar and the screen edge
making it appear to be floating.

This usually looks best if the [BarBorder](BarBorder) functionality is enabled and if the padding
matches that of the outer gaps.

![BarBorder.jpg](features/functionality/BarBorder.jpg)

The amount of padding are controlled by the `vertpad` and `sidepad` settings in
[config.h](Configuration#bar-padding-outer).

The padding can also be toggled during runtime using the [togglebarpadding](togglebarpadding)
function.

```bash
$ duskc run_command togglebarpadding

```

Back to [Functionality](Functionality).