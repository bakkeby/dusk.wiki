Status2d is a form of markup language that allows for text colours to be specified as well as simple
rectangle drawing.

As the name suggests this is primarily intended for status text, but can be used for other things
as well such as the indicators, layout symbols and workspace icons.

| Annotations    | Description                                                                     |
|----------------|---------------------------------------------------------------------------------|
| **^rx,y,w,h^** | Draw a rectangle of width `w` and height `h`, with its top left corner at (`x`,`y`) relative to the X drawing cursor. Note special values below. |
| **^c#FF0000^** | Set foreground colour                                                           |
| **^b#55CDFC^** | Set background colour, only applies to text                                     |
| **^f\<px\>^**  | Move the X drawing cursor forward by \<px\> pixels. Note that you have to move the cursor forward enough to display your drawing (by the width of your drawing) as otherwise it may be overwritten by text. |
| **^fp^**       | Move the X drawing cursor forward by left padding (`lpad`) amount of pixels     |
| **^d^**        | Reset colours back to default                                                   |
| **^C\<num\>^** | Set foreground colour to terminal colour 0-15                                   |
| **^B\<num\>^** | Set background colour to terminal colour 0-15                                   |
| **^w^**        | Swaps the current foreground/background colours. Useful when drawing multiple rectangles on top of one another. |
| **^v^**        | Saves the current colour scheme so it can be restored later with the **^t^** tag. This way a script can modify colours in the middle of the bar agnostic to what colour was set previously. |
| **^t^**        | Restores the last colour scheme saved by the **^v^** tag                        |
| **^.^**        | Toggles whether or not to fill the background with colour when drawing text     |

## Drawing rectangles

When drawing rectangles the characters of "w" and "h" can be used in place of numbers to indicate
upper boundaries. This can be useful for when the size is not known up front.
* if the `x` value is "w" then it means start drawing at the far right of the available space
* similarly if the `y` value is "h" then start drawing at the bottom of the available space
* if the `w` value is "w" then the width is the maximum available space and
* if the `h` value is "h" then the height is the maximum available space

When drawing rectangles negative values can be used to start drawing from the opposite side or to
specify a value less than the maximum.
* if the `x` value is -3 then the drawing will start at 3 pixels left of the right hand side of the
  available space
* if the `y` value is -3 then the drawing will start at 3 pixels above the bottom of the available
  space
* if the `w` value is -6 then the width will be 6 pixels less than the available space and
* if the `h` value is -6 then the height will be 6 pixels less than the available space

## Examples

Example for drawing a battery icon:
* draw the nose: "^r00,07,02,04^"
* draw the battery: "^r02,04,22,10^"
* fill it so that the border stays: "^c#000000^^r03,05,20,08^"
* fill it with the remaining capacity: "^c#FFFFFF^^r10,05,13,08^"
* reset the colour scheme: "^d^"
* forward the cursor: "^f24^"

Put it all together:
* "^r0,7,2,4^^r2,4,22,10^^c#000000^^r3,5,20,8^^c#FFFFFF^^r10,5,13,8^^d^^f24^"

This can then be set to status number 7.

```sh
$ duskc run_command setstatus 7 "^r0,7,2,4^^r2,4,22,10^^c#000000^^r3,5,20,8^^c#FFFFFF^^r10,5,13,8^^d^^f24^"
```

Here is a basic example setting different colours:

```sh
$ duskc run_command setstatus 9 "[status2d] ^c#FF0000^red text with blue rectangle^c#55CDFC^^r3,3,14,14^^f20^^c#FFFFFF^^b#F7A8B8^ and white text on pink background"
```

Refer to [custom 2d indicators](Configuration#custom-2d-indicators) configuration and the
[Bar Indicators](Bar_Indicators#custom-2d-indicators) page for more practical examples.

---

Back to [Functions](Functions) > [Bar](Bar) > [Status Module](Status_Module).
