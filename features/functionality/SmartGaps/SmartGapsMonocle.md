By default tiled windows in monocle layout are laid out with 5px outer [gaps](Gaps), controlled by
the `gappoh` and `gappov` settings in [config.h](Configuration#gap-sizes).

![SmartGaps_normal.jpg](features/functionality/SmartGaps/SmartGaps_normal.jpg)

If the `SmartGapsMonocle` functionality is enabled then the outer gaps are multipled with the value
of the `smartgaps_fact` variable defined in [config.h](Configuration#smartgaps_fact).

By default this value is 0 which means that outer gaps are removed.

![SmartGaps_0x.jpg](features/functionality/SmartGaps/SmartGaps_0x.jpg)

While many people prefer seeing no gaps when there is only one tiled client some tend to want more
exaggerated gaps in this situation.

Here is an example where `smartgaps_fact` is set to 6 giving outer gaps of 30px.

![SmartGaps_6x.jpg](features/functionality/SmartGaps/SmartGaps_6x.jpg)

The [SmartGaps](SmartGaps) functionality enables the above features for all layouts when only a
single tiled client is present.

Back to [Functionality](Functionality).
