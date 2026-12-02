# WebDevCody's game-making advice

This page keeps a copy of [WebDevCody's](https://x.com/webdevcody) level-design workflow so MoBlockz kids and the agents who help them can follow it. Tyrone asked for it to be added to the default GitHub instructions after Cody shared the steps on X.

- **Author:** WebDevCody ([@webdevcody](https://x.com/webdevcody))
- **Date:** 2 December 2026, 3:19–5:02 AM UK (Europe/London)
- **Source thread:** [https://x.com/webdevcody/status/2127965846840713659](https://x.com/webdevcody/status/2127965846840713659)
- **Default rules:** the short version lives in [`GLOBAL_AGENTS.md`](../GLOBAL_AGENTS.md) under **Making Levels Fun**.

The opening post includes a video (about 2 minutes 24 seconds) of the carnival simulator Cody was talking about.

## Kid-friendly summary

Cody's advice is a step-by-step way to build a level that is fair and fun *before* you spend time making it look pretty. First pick a setting and try several map layouts, then choose the one with good walking distances to the goals and fair places for enemies to appear. Block the level out with simple shapes, test it many times, and aim for a challenge that people win about half the time in around three minutes. Play it yourself, and only after it feels right add sounds, decorations, and textures. Then play again and fix anything that still isn't fun or fair.

Cody said Claude Opus 5.5 works well for this. Fable might be better for art and rendering if you can afford it, but in this workflow he said he doesn't actually use Fable.

## Checklist

- [ ] Pick a setting first (for example, a carnival).
- [ ] Generate a few 2D map layouts and pick the one that looks best.
- [ ] Check walking distance to objectives, and the path from enemy spawns to the player.
- [ ] Gray-box the level first (simple shapes, no fancy art yet).
- [ ] Run about 20 test playthroughs (bots are fine). People should win about 40–60% of the time.
- [ ] If it is too hard, ease the objectives or add more weapons and ammo.
- [ ] A good round should take about 3 minutes to win.
- [ ] Play through the level yourself.
- [ ] Add ambient sounds, props, and textures last. This step is expensive, so do it only when the level already works.
- [ ] Play again and fix anything that isn't fun or balanced.

## Full thread (verbatim)

Posts are in time order. Unrelated replies from other people in the same conversation are omitted. Times are UK (Europe/London).

### WebDevCody — 3:19 AM UK

> we've used $35.6k worth of claude api token just to end up building a carnival simulator...

https://x.com/webdevcody/status/2127965846840713659

(Video attached, about 2 minutes 24 seconds.)

Cody also posted a follow-up media reply at 3:19 AM UK: https://x.com/webdevcody/status/2127965850082869736

### Tyrone Robb (@tyronerobb) — 4:42 AM UK

> Very good for a fable one shot 😂.  What model/setting is best for games?

https://x.com/tyronerobb/status/2127986643122749572

### WebDevCody — 4:46 AM UK

> idk opus 5.5 does well, fable probably better if you have the money

https://x.com/webdevcody/status/2127987764989993219

### Tyrone Robb — 4:52 AM UK

> What’s the workflow on it. Fable first then opus on grunt work? I’ve only built SaaS type things.

https://x.com/tyronerobb/status/2127989334502514955

### WebDevCody — 4:57 AM UK

> depends, as an example to make a level, pick a setting (carnival), use opus to generate 2d maps of level variants,  run pathing formulas for walk distance to objectives and zombie spawns to human, then I score them and pick which one I think looks good

https://x.com/webdevcody/status/2127990510329458840

### WebDevCody — 4:59 AM UK

> then I let opus gray box the level and run a simulation of bots 20 rounds to play through to verify the win rate is 40-60% for humans, then tweak the level or objectives if too hard, or add more weapons & ammo, then verify the time to win is around 3 minutes

https://x.com/webdevcody/status/2127990894569881943

### WebDevCody — 5:00 AM UK

> manually play through, then I run a full opus 5.5 workflow with multiple sub agents over the map to make it real, add ambient sounds, good props, use codex to generate nice textures, etc.  you want to do this at the end because it burns through a lot of tokens

https://x.com/webdevcody/status/2127991297524879400

### WebDevCody — 5:01 AM UK

> then after map is created and polished I play through a few times and do follow up prompts to fix issues and tweak for improving how fun it is and balanced

https://x.com/webdevcody/status/2127991564269944876

### WebDevCody — 5:02 AM UK

> now that I type this idk when to use fable because I don't

https://x.com/webdevcody/status/2127991825021481074

### Tyrone Robb — 5:02 AM UK

> Thank you so much. Hopefully, they start coming out better than flappy bird soon. 😂

https://x.com/tyronerobb/status/2127991771888025935

### Tyrone Robb — 5:04 AM UK

> From what I’ve seen in web and video, fable is better at art and rendering

https://x.com/tyronerobb/status/2127992327574544811

### Tyrone Robb — 5:06 AM UK

> Thanks for the advice brother 🙏

https://x.com/tyronerobb/status/2127992770371690721

Tyrone also asked, at 5:03 AM UK, for this advice to be added to the default GitHub instructions: https://x.com/tyronerobb/status/2127992045495369941
