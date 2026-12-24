# Generating images
Images made with AI are welcome under the rules in [Contributing](../../CONTRIBUTING.md#ai-and-creativity): AI speeds up your creativity and does not replace it. You choose, correct and answer for the result.

## Steps

1. Give the tool the [example picture](images/style_example.jpg) and the [size chart](images/sizes.png) as style references, if it accepts pictures.
2. Use the prompt below and fill in the parts between brackets from the subject's page.
3. Pick one result and correct it by hand: outline, light, colours, hands, eyes and weapons.
4. Remove the background, scale it to its size in metres × 128, and go through the [check list](view.md#check-before-you-submit).
5. In the pull request, name the tool and say what you changed by hand.

## Prompt

> 2D game character, inked cartoon style. [Subject and what it is known by]. Full body, seen from the side, facing right, standing upright. Thick, even, dark purple-brown outline. Flat colours with one hard-edged shadow on the lower right, light from the upper left. Round, chunky shapes and few details. Main colours: [hex codes]. Plain white background, no ground, no shadow under the feet, no text.

For a person, add: "Three heads tall, large head, big hands, small dot eyes."

Leave out: gradients, textures, realistic lighting, thin sketchy lines, blood, logos, and the names of living artists or other games.

### Example

> 2D game character, inked cartoon style. A small living tree stump with a cut top showing its rings, one twig arm with a leaf, slanted yellow-green eyes. Full body, seen from the side, facing right, standing upright. Thick, even, dark purple-brown outline. Flat colours with one hard-edged shadow on the lower right, light from the upper left. Round, chunky shapes and few details. Main colours: #6e4c35, #c9a26a, #7f9148, #c8f04a. Plain white background, no ground, no shadow under the feet, no text.

This prompt has not been tried in an image tool yet. Whoever tries it first can improve it with a pull request.

## When it does not fit

- **The outline is too thin or uneven:** scale first, then redraw the outline at 8 pixels.
- **The colours are off:** replace them with the values in [Colours](colors.md).
- **Parts are needed for animation:** cut the picture into parts and draw what was hidden.
