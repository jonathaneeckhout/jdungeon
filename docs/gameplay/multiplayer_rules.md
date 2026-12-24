# Multiplayer rules
This document gives the exact rules for playing together in the MVP: who is
rewarded for a fight, how loot, bosses and parties work, and how players chat
and keep friends. [Social gameplay](social.md) describes the intent behind
them.

The rules are decided. The numbers are starting values, meant to be tuned by
playtesting. That covers the 5% for credit, every duration and distance, the
chat limits and the size of the friends list.

## Credit for a fight

A player earns credit for a monster by contributing at least 5% of its maximum
health. Credit is all or nothing, and nobody's credit reduces anyone else's.

| Action | Contribution |
| --- | --- |
| Damage to the monster | 1 per point, counted in full even if the monster had less health left |
| Healing a player who is on the monster's threat list | 1 per point of health restored |
| A shield absorbing the monster's damage | 1 per point absorbed, to whoever cast the shield |

When the monster is defeated, every player with credit receives:

- its full experience, not split between players and adjusted only for the
  player's own level, as [Progression](progression.md) describes
- one count for each matching quest objective they have active
- their own loot roll

The details:

- **How much is needed:** a level 1 normal monster has 120 health, so credit
  needs 6 points. One basic attack is enough on a normal monster of the
  player's own level.
- **Separate from threat:** contribution never goes down. Being defeated,
  walking away or using Roll Back does not remove it. Walking near a hostile
  monster gives threat but no contribution.
- **Groups:** monsters placed as a group share one record, and so do a boss and
  the monsters it summons. Damage to one counts for all of them, so players can
  split their targets.
- **Summoned monsters** give no experience, loot or quest counts of their own.
  They disappear when the boss is defeated.
- **Clearing:** the record is cleared when the monster, or its whole group, is
  defeated or gives up.
- **Presence:** the player can be anywhere in the game world at the moment of
  defeat. Someone defeated during the fight still gets everything they earned.
  Someone who lost their connection gets it on returning within 5 minutes,
  unless the server restarted.
- **Party or not** makes no difference to credit.

Because rewards are not split, a group earns experience faster than one player
alone. This is accepted, so that a stranger's help never costs anyone anything.

## Loot

Loot is personal. Each player with credit gets their own drops, which nobody
else can see or take.

- **Rolling:** the server rolls the monster's drop table once for each player
  with credit. Every drop has a plain percentage chance, independent of earlier
  rolls. This may change after the MVP.
- **Gold:** when a monster drops gold, it is part of the same personal roll and
  is not split.
- **Where it lies:** on the ground where the monster fell. Players right-click
  their own drops to collect them.
- **How long:** 5 minutes, then it disappears. That leaves time to walk back
  after being defeated. A server restart also removes it.
- **Leaving the game** does not remove drops before their 5 minutes are over.
- **Full inventory:** the drop stays on the ground and the game says why.
- **Quest items** drop only for players with credit who have that objective
  active and still need the item.

## Bosses in the shared world

Anyone can join a boss fight, and there are no private copies. In the MVP a
boss has the same health and attack for any number of players. Everyone with
credit is rewarded every time, and there is no limit on repeats.

A boss is designed for four players, so a crowd defeats it much faster. In a
simple simulation without special abilities, twelve level 5 players needed about
13 seconds for a boss with 3,456 health. This is an accepted risk for the MVP.
If playtests show that it spoils the fight, health that grows with the number of
players is the first change to consider.

## Parties

A party is up to four players who can find, heal and talk to each other easily.
It does not change rewards, so nobody has to join one to be rewarded fairly.

A party gives:

- party chat at any distance
- each member's health in the party panel, where a click selects them for
  healing
- members shown on the map

### Creating and leaving

- **Inviting:** select a player, or use the friends list or a character name.
  The party is created when the first invitation is accepted.
- **Invitations** work at any distance, last 60 seconds and can be declined. A
  player can have one open invitation at a time. The inviter is told if the
  player declines, is already in a party or has another invitation open.
- **Leader:** the player who sent the first invitation. Only the leader invites
  and removes members, or passes on the lead.
- **Leaving:** anyone can leave at any time. If the leader leaves, the member
  who has been in the party longest takes over.
- **Disconnecting:** the member keeps their place for 5 minutes, greyed out in
  the panel. A disconnected leader passes the lead on at once.
- **Ending:** the party ends when one member is left, or when the server
  restarts. Being defeated or changing zone does not affect it.

### Party range

There is no party range. Credit depends on what each player did, so no distance
check is needed. Members who are apart do not share experience, loot or quest
counts. Healing still uses each skill's own range.

### Quest progress in a party

Quest progress stays personal, and members progress together by doing things
together.

| Objective | Who progresses |
| --- | --- |
| Defeat monsters | Everyone with credit who has the objective active |
| Collect items from monsters | The same players, each with their own drops |
| Visit a place | Each player who goes there |
| Interact with an object or NPC | Each player who does it. Quest objects are never used up. |

Members on different steps can still help each other, but a defeat counts only
for those whose current objective needs it.

## Chat

| Channel | Who receives it | How to use it |
| --- | --- | --- |
| Local | Every player within 30 m | Type a message |
| Party | All party members, at any distance | `/p message` |
| Private | One online player, by character name | `/w name message`, and `/r message` to reply |

- **Length and speed:** up to 200 characters per message and 5 messages per 10
  seconds. Beyond that, the game asks the player to wait.
- **Failed private messages:** if the player is not online, the sender is told
  and the message is not kept.
- **History:** players see only messages received since they logged in.
- **Plain text:** links are not clickable.
- **Blocking:** a player can block another character. That hides their chat,
  private messages, party invitations and friend requests. The blocked player is
  not told.
- **Moderation:** a server administrator can mute a character for a set time.

## Friends

- **Adding:** send a request to an online player. The other player must accept,
  because friends can see where you are. An unanswered request ends when either
  player logs out.
- **What friends see:** online or offline, level, class and current zone.
- **From the list,** a player can send a private message, invite to a party, or
  remove the friend.
- **Removing** works for both sides at once, without a message.
- **Per character:** the list belongs to a character, not an account, and holds
  up to 50 friends.

## Worked example: a boss, a party of four and a passer-by

The boss has 3,456 health, so credit needs 173 points. The contributions are
made up to show the rule.

| Player | Damage | Healing or shield | Contribution | Result |
| --- | --- | --- | --- | --- |
| Warrior | 1,000 | 0 | 1,000 | Full experience and own loot |
| Mage | 960 | 72 absorbed | 1,032 | Full experience and own loot |
| Ranger, defeated near the end | 880 | 0 | 880 | Full experience and own loot, waiting for 5 minutes |
| Monk | 516 | 260 healed | 776 | Full experience and own loot |
| Passer-by who left early | 100 | 0 | 100 | No credit |

## Acceptance tests

- [ ] Two players who each land a hit on the same level 1 normal monster both
  get its full experience, one quest count and their own loot.
- [ ] Neither player can see or collect the other's drops.
- [ ] A Monk who only heals gets credit after restoring 5% of a boss's maximum
  health to players on its threat list.
- [ ] A player who walks near a hostile monster and does nothing gets no credit.
- [ ] A player defeated after earning credit still gets experience and loot.
- [ ] A player who loses their connection after earning credit gets experience
  and loot on returning within 5 minutes.
- [ ] A boss has the same maximum health with two players as with eight.
- [ ] A party member who did nothing gets no experience, loot or quest count.
- [ ] A party continues after its leader disconnects.
- [ ] A blocked player's messages, invitations and friend requests never appear.
