With over 250 topics according to my own estimate this is likely going to be a work in progress
for a long time.

In the meantime if there is any specific information you would like covered here then let me know
and I'll try to add that sooner rather than later.

![dusk.jpg](dusk.jpg)

The dusk tiling window manager has its roots in dwm where the main differences relate to using
workspaces instead of tags and how the bar works.

## Backstory

dusk is an evolution of [dawn](https://github.com/bakkeby/dawn) which again is derived from
[dwm-flexipatch](https://github.com/bakkeby/dwm-flexipatch).

I like think of dwm as a puzzle video game, with DLCs provided via patches. At some point I had
played it to death and finished most of the DLCs so I wanted some new challenges.

Having spent so much time working on the implementation, and maintenance, of dwm-flexipatch there
were some underlying issues with dwm that became more apparent over time and started to get really
annoying.

Because of this I felt the urge to make some more drastic changes, but I couldn't just start making
changes to dwm-flexipatch as that would go against the idea and purpose of that project (and
arguably that was taken too far already with the barmodules implementation).
So I needed a new dawn and that ended up being the name of my build as I wanted something that
sounded similar to dwm, was easy to pronounce, but also had some meaning.

dawn ended up being a refinement of previous works introducing client flags which simplified rules
handling and functionality that could be turned on or off during runtime.

There was something that nagged me though and that had to do with tags. I love the concept of tags
and how they are intended to be used to create a combined view of the windows you want shown at any
time. Then there is the pertag patch which allows the user to have a different layout, etc., on a
per tag basis. In a way it creates the illusion that each tag is a separate workspace, and kind of
gives something one might refer to as a "best of both worlds" given that you can still combine tags.
But in the end the pertag patch taints the purity and concepts of tags.

Implementing actual workspaces, where each workspace has their own client stack, is something that
I was very interested in and curious about. I had attempted this two times in the past, only to give
up due to the sheer complexity and amount of work needed to pull something like that off. When you
have more than four thousand compilation errors to address before you can even test your changes
then that can start to become dissuading.

It was a festering idea that was hard to let go of and an itch that needed to be scratched, so
fuelled with a craving for a new challenge I decided to have another go at it. I had more clear
strategies in place, like separating the workspace from the monitor and keeping tags as-is. The
first working version actually had nine workspaces plus nine tags per workspace. Interesting enough
as an idea, but way too confusing for even veteran users. I later refactored the tags out.

When it came to the name going from dawn to dusk was a fairly obvious choice.

The main difference between dawn and dusk is that dawn uses tags while dusk uses workspaces.

dusk is actively being maintained whereas dawn is subject to bugfixes, but no new features.
The future of dawn going forward has not yet been decided.

The documentation in this wiki is primarily written for dusk although most details apply to dawn
as well.

If you are unsure where to start then have a look at the [Features](Features) page.
