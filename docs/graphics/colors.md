# Colours
Each map has its own scheme for the landscape. Players, danger and the interface keep the same colours everywhere, so that a player learns them once.

## Landscape

| Use | Clover Day | Old Forest |
| --- | --- | --- |
| Where | Stillroot and Clover Meadow | Waking Forest |
| Outline | `#2b2130` | `#262019` |
| Shadow tint | `#3a2c5a` | `#2f2a26` |
| Grass | `#8fbf5a` | `#7d8f55` |
| Grass, light patch | `#a5cf6b` | `#8f9f62` |
| Grass, tufts | `#74a84c` | `#677a48` |
| Path | `#dfc38c` | `#b99d70` |
| Path, pebbles | `#cfae74` | `#a5885d` |
| Leaves, dark | `#4f9a4a` | `#55713c` |
| Leaves, light | `#77b94f` | `#7f9148` |
| Pine | `#2f7d5b` | `#3d5c46` |
| Bark | `#8a5a3b` | `#6e4c35` |
| Cut wood | `#e0b877` | `#c9a26a` |
| Stone | `#a9b0ad` | `#96978a` |
| Flowers | `#f4f0e6`, `#f0a63c` | `#e6dcc0`, `#c9703c` |

![The same scene in Old Forest colours](images/style_example_forest.jpg)

**Shadow colour:** mix 25% of the shadow tint into the base colour. Do not add black, because that makes colours dirty.

## Same everywhere

| Use | Colour |
| --- | --- |
| Warrior | `#c8453b` |
| Mage | `#4b62c9` |
| Ranger | `#1f8f92` |
| Monk | `#e79a2d` |
| Steel | `#c9d1d8` |
| Leather | `#7c4f34` |
| Cloth | `#f1e7d0` |
| Danger on the ground | `#e5482f`, as a clear edge with a fill at 35% |
| Rootstone light | `#8ff0c8` |
| Skin | Any natural tone. The examples use `#f0c39a` and `#a86f4a`. |

## Interface

| Use | Colour |
| --- | --- |
| Panel | `#3c2b32`, 95% solid |
| Panel edge | Outline `#2b2130` with a thin line of `#e0b877` inside |
| Text | `#fff6e2` |
| Health | `#d9433f` |
| Mana | `#3f7fe0` |
| Rage | `#d9682b` |
| Focus | `#1f8f92` |
| Spirit | `#e79a2d` |
| Experience | `#a77be0` |
| Healing numbers | `#5fd08a` |
| Critical hits and gold | `#f6c945` |

Titles and names use the font Baloo 2, and other text uses Nunito. Both are free under the SIL Open Font License.

## Rules

- **Red on the ground means danger.** Nothing in the landscape uses that red.
- **Figures differ from the ground** in lightness and not only in colour. Test a picture in greyscale.
- **Colour is never the only signal,** as [Interface](../gameplay/interface.md#windows-and-panels) says. A class is also known by its shape, and a slam area also by its edge.
