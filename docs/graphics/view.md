# Visual style
This is the starting page for everyone who draws or generates images for JDungeon. It fixes the drawing style, the camera and the dimensions, so that pictures by different makers fit together. The other pages cover [colours](colors.md), [player characters](player.md), [monsters](monsters.md), [items and icons](items.md) and [generating images](generating_images.md).

The look continues that of the first version of JDungeon. Sizes and colour values are starting values that can still change.

![A fight with Old Splinter in the Waking Forest](images/example_waking_forest.png)

![Hunting boars in Clover Meadow](images/example_clover_meadow.png)

Both scenes are put together from the old art, to show the look to aim for. Who made it is in the [credits](images/CREDITS.md).

## The style in short

**Inked figures in a dense, dark world.** People and monsters are drawn like a comic for grown-ups: black ink lines, muted colours and dry humour. The land around them is detailed, shadowy and a little overgrown.

### Figures: people, monsters, weapons and items

- **Line:** a black ink outline, `#0f0c0c`, slightly uneven like a real pen. It is about 4 pixels thick in a file drawn at 128 pixels per metre, with thinner lines for folds, scales and cracks inside.
- **Fill:** flat, muted colours with one darker tone for shadow. Large subjects can have a second one.
- **Proportions:** believable, not cute. An adult is four heads tall with a long body, a real nose and small eyes.
- **Material:** show what things are made of. Chainmail has rings, bark has cracks, and leather has seams.
- **Expression:** calm, tired, sly or grim. No big sparkling eyes and no permanent smiles on monsters.

### Scenery: ground, plants, rocks and buildings

- **Technique:** detailed pixel art at 32 art pixels per metre, shown at double size. One ground tile is one metre.
- **Density:** the edge of a place is thick with trees, bushes, logs and stones. The places where people fight stay open.
- **Edges:** paths and grass end in loose stones and tufts, never in a straight line or a smooth curve.
- **Traces of people:** tents, stumps, barrels and cold campfires tell what happened here.
- **Light:** dim. The ground is darker than the figures, so that figures stand out without a glow.

### Avoid

Round toy-like shapes, oversized heads, thick even outlines, bright candy colours, empty flat lawns, and gore.

## Camera

- The ground is seen from above, so a circle on the ground is a true circle. Ranges and slam areas are drawn exactly as the rules measure them.
- Figures, trees and buildings are drawn from the side and stand upright on that ground. Figures are turned slightly towards the viewer.
- Figures face left, as all the old ones do. The game mirrors them to face right, so there are no separate drawings for walking up or down.
- What stands lower on the screen is drawn in front.
- The game adds the shadow under a figure. It is not part of the picture.

## Dimensions

The game shows 64 pixels per metre on its 1920 × 1080 canvas, as described in [Interface](../gameplay/interface.md#game-screen). **Figures are drawn at 128 pixels per metre** or larger, so they stay sharp on a 4K screen.

![Monsters and the four classes against a scale in metres](images/sizes.png)

| Subject | Height | In the file |
| --- | --- | --- |
| Adult | 1.8 m | 230 px |
| Tree | 4 to 6 m | Scenery: 130 to 190 art pixels |
| Bush | 1 to 1.5 m | Scenery: 32 to 48 art pixels |
| Small tent | 2.3 m | Scenery: 74 art pixels |

Monster sizes are in [Monsters](monsters.md).

Pixel art gets slightly uneven pixels when the browser window scales the canvas. How the game should smooth that still has to be tried.

## Files

- PNG with a transparent background.
- Figures have 16 pixels of empty space on every side. The point where they touch the ground is in the horizontal middle, 16 pixels above the lower edge.
- Moving figures come in separate parts, such as head, body, arms, legs and weapon, each drawn whole where another part covers it. All parts of one figure use the same canvas size, so they fit when laid on top of each other.
- Names are in snake_case and start with the `id` of the design sheet: `stumpling_body.png`.
- Keep the source file with layers, and name the maker, source and licence as [Contributing](../../CONTRIBUTING.md#art-and-sound) asks.

## Check before you submit

- [ ] Placed in one of the example scenes, it looks like it belongs there.
- [ ] Filled in completely black, it can still be recognised by its shape.
- [ ] The outline is black ink and as thick as that of the figures around it.
- [ ] The colours are muted, and come from [Colours](colors.md) or are close to them.
- [ ] The proportions are those of an adult, not of a toy.
- [ ] The size matches the table.

## Not covered yet

- Animation: how many movements a figure has and how fast they are.
- Houses, indoor places and the look of the world map.
- The logo.
