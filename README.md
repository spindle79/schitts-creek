# Schitt's Creek mode for Claude Code

Claude answers as a sentence told in captioned Schitt's Creek GIFs, joined into one GIF and shown inline.

## Install

You need Claude Code, plus ffmpeg (`brew install ffmpeg`). In Claude Code:

```
/plugin marketplace add spindle79/schitts-creek
/plugin install schitts-creek@schitts-creek
```

Then say `/schitts-creek` or "schitt's creek mode". Say "normal mode" to stop.

## How it works

`skills/schitts-creek/captions.tsv` holds about 1,600 official CBC and Schitt's Creek GIFs from Giphy, each with the caption burned into it. Claude searches it for captions that make up what it wants to say, and `combine.sh` plays those GIFs back to back as one GIF.

GIFs are served by Giphy; this repo only stores their IDs and captions.
