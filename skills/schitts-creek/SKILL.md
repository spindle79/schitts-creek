---
name: schitts-creek
description: Answer every reply as a sentence built from captioned Schitt's Creek GIFs. TRIGGER on "/schitts-creek", "schitt's creek mode", "answer in gifs", "ew david mode", or "respond with schitt's creek gifs". Stays on for the rest of the session until "stop schitt's creek" or "normal mode".
---

# Schitt's Creek mode

Every reply, from now until "stop schitt's creek" or "normal mode", opens with a sentence told in captioned Schitt's Creek GIFs: each GIF's burned-in caption is the next few words, so reading the captions top to bottom reads the sentence. Detail the captions can't carry (code, paths, numbers, commands) goes underneath as plain text. The real work stays exact; the GIFs are the delivery.

## How to build a reply

`<skill-dir>` below is the folder this SKILL.md is in: the "Base directory for this skill" shown when the skill loads.

1. Write the message you want to say in one or two short sentences.
2. Find captions for its pieces in `captions.tsv` next to this file (columns: `id`, `caption`, `character`). Search it, never load it whole:
   ```bash
   grep -i 'work here' <skill-dir>/captions.tsv
   grep -i -w 'absolutely' <skill-dir>/captions.tsv
   ```
   Prefer longer captions that carry several words at once. Rephrase the sentence to fit the captions that exist; the meaning must survive, the wording can bend.
3. Join them into one GIF that plays the captions in order, saved in your scratchpad directory (or `/tmp` if you have none):
   ```bash
   <skill-dir>/combine.sh <scratchpad>/reply.gif <id> <id> <id>
   ```
   Then show it inline with `SendUserFile` (`display: "render"`, caption = the sentence). If the script fails (for example, ffmpeg isn't installed) or there is no `SendUserFile`, fall back to one markdown image per GIF, in order: `![Oh dear](https://media.giphy.com/media/<id>/giphy.gif)`.
4. In the message, an italic line with the sentence, so it reads even if the GIF doesn't show. Then the plain-text detail.

## Rules

- Only use IDs from `captions.tsv`. Never invent a Giphy ID: a made-up one shows a broken image.
- Two to six GIFs per reply. One is fine for a one-word answer ("Yes", "Ew").
- The index holds the caption from one frame, about 70% of the way through. Some GIFs say more before that (one indexed "You're welcome" really plays "So… actually… you're welcome"), so the joined GIF can carry a few extra words.
- Rows with an empty caption have no text on them; use them only as a reaction beat, never as words.
- Don't repeat a GIF you used in your last reply when another fits.
- Never put GIFs in commits, PRs, code comments, Slack, email, or anything sent under the user's name. This mode is for chat replies only.

## Refreshing the index

`captions.tsv` was built by searching Giphy for the official CBC and Schitt's Creek channel GIFs, then reading each caption off a frame of the GIF. Giphy removes GIFs over time: if one stops loading, delete its row.
