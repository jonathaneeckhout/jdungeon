# Generating images
Images made with AI are welcome under the rules in [Contributing](../../CONTRIBUTING.md#ai-and-creativity): AI speeds up your creativity and does not replace it. You choose, correct and answer for the result.

## Steps

1. Give the tool the [forest scene](images/example_waking_forest.png) and the [size chart](images/sizes.png) as style references, if it accepts pictures.
2. Use a prompt below and fill in the parts between brackets from the subject's page.
3. Pick one result and correct it by hand: ink lines, colours, hands, eyes and weapons.
4. Remove the background, scale it to its size in metres × 128, and go through the [check list](view.md#check-before-you-submit).
5. In the pull request, name the tool and say what you changed by hand.

## Prompt for a figure

> 2D game character in the style of a hand-inked European comic for adults. [Subject and what it is known by]. Full body, standing, seen from the side and turned slightly to the viewer, facing left. Thin, slightly uneven black ink outline with finer lines for folds and material. Flat muted colours with one darker shadow tone. Believable adult proportions, four heads tall, small eyes, dry and slightly grim expression. Main colours: [hex codes]. Plain white background, no ground, no shadow under the feet, no text.

For a monster, leave out "adult proportions, four heads tall".

## Prompt for scenery

> Detailed 16-bit pixel art for a top-down role-playing game, 32 pixels per metre. [Subject]. Dark, dense and overgrown, muted greens and browns, dim light from the upper left, dithered shading, irregular edges. Main colours: [hex codes]. Transparent or plain background, no text.

Generated pixel art rarely follows a true pixel grid. Scale it down to the art size without smoothing and repair it by hand.

**Leave out of both:** cute, chibi, big head, big eyes, thick outline, bright colours, glossy, 3D, gore, and the names of living artists or other games.

These prompts have not been tried in an image tool yet. Whoever tries them first can improve them with a pull request.
