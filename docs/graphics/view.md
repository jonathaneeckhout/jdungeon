# Visual style
This is the starting page for everyone who draws or generates images for JDungeon. It fixes the drawing style, the camera and the dimensions, so that pictures by different makers fit together. The other pages cover [colours](colors.md), [player characters](player.md), [monsters](monsters.md), [items and icons](items.md) and [generating images](generating_images.md).

Sizes and colour values are starting values that can still change.

![A fight in Clover Day colours, drawn in the JDungeon style](images/style_example.jpg)

The example is a sample that shows the direction. Finished art can be richer, as long as it follows the rules below.

## The style: inked cartoon

- **Outline:** one dark, even outline around every figure and object, in the outline colour of its scheme and never pure black. It is 8 pixels thick in a file drawn at 128 pixels per metre, whatever the size of the subject.
- **Fill:** flat colours. No gradients, textures or photo material.
- **Shadow:** one hard-edged shadow shape per part, on the lower right. Light always comes from the upper left.
- **Shapes:** round and chunky, with few details. If a detail disappears at 64 pixels per metre, leave it out.
- **Mood:** friendly with a bit of mischief. Monsters can be grim, but there is no blood or gore.
- **Ground:** grass, paths and floors have no outline, so that everything with an outline is something a player can meet, use or bump into. Flowers and grass tufts have none either.

## Camera

- The ground is seen from straight above, so a circle on the ground is a true circle. Ranges and slam areas are drawn exactly as the rules measure them.
- Figures, trees and buildings are drawn from the side and stand upright on that ground.
- Figures face right. The game mirrors them to face left, so there are no separate drawings for walking up or down. Text and other marks that cannot be mirrored do not belong on a figure.
- What stands lower on the screen is drawn in front.
- The game adds the soft shadow under a figure. It is not part of the picture.

## Dimensions

The game shows 64 pixels per metre on its 1920 × 1080 canvas, as described in [Interface](../gameplay/interface.md#game-screen). **Art is drawn at 128 pixels per metre**, twice that, so it stays sharp on a 4K screen.

![Stumpling, bushling, the four classes, Old Splinter and a tree against a scale in metres](images/sizes.png)

| Subject | Height | In the file |
| --- | --- | --- |
| Person | 1.8 m, without a hat | 230 px |
| Bush | 0.9 m | 115 px |
| Rootstone | 1.8 m | 230 px |
| Pine | 2.7 m | 346 px |
| Leaf tree | 3.5 m | 448 px |
| House door | 2.2 m | 282 px |

Monster sizes are in [Monsters](monsters.md). Trees and houses are smaller than in real life, so that they hide less of a fight.

## Files

- PNG with a transparent background and 16 pixels of empty space on every side.
- The point where the subject touches the ground is in the horizontal middle of the picture, 16 pixels above the lower edge.
- Moving figures come in separate parts, such as head, body, arms, legs and weapon, each drawn whole where another part covers it. One set of parts is then enough for every animation.
- Names are in snake_case and start with the `id` of the design sheet: `stumpling_body.png`.
- Keep the source file with layers, and name the maker, source and licence as [Contributing](../../CONTRIBUTING.md#art-and-sound) asks.

## Check before you submit

- [ ] Placed next to the example at half size, it looks like it came from the same game.
- [ ] Filled in completely black, it can still be recognised by its shape.
- [ ] The outline has the same thickness as its neighbours in the game.
- [ ] Light comes from the upper left.
- [ ] The size matches the table, measured in pixels.
- [ ] All colours come from [Colours](colors.md) or are close neighbours of them.

## Not covered yet

- Animation: how many movements a figure has and how fast they are.
- Buildings, indoor places and the look of the world map.
- The logo.
