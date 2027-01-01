---
name: pr-visuals
description: Create a diagram and attach it to a GitHub pull request. Use when a PR changes architecture, infrastructure, data flow, or anything else a reviewer would grasp faster from a picture. Not needed for small or local changes.
---

# PR visuals

Draw a hand-written SVG, render it to PNG, and attach it with `gh`. Never use Mermaid.

## Draw

- Start with the claim: write the one sentence the picture should prove, and leave out anything that doesn't support it.
- Show what changed. Make new or changed parts stand out and mute existing ones, or draw before and after.
- Take names, ports and arrow directions from the code, not from memory.
- Label the arrows ("sends logs", not a bare line) and put labels on the marks themselves instead of in a legend.
- Use a `viewBox` about 960 wide, text 13px or larger, and system fonts.

Keep the style minimal, as in [example.svg](example.svg). Copy its style, not its layout:

| Part | Style |
|---|---|
| Background | White card, `#d8dee4` border, 12px corners, so it reads in GitHub's light and dark themes |
| New or changed | `#1f2328` outline and bold title, no fill |
| Existing | `#d1d9e0` outline, `#59636e` title |
| Arrows | `#1f2328`, with `#59636e` labels |
| Accent | `#cf222e`, only for the one thing the reader must notice |

Lines are about 1.2px wide.

## Render

Work in a temp folder. Never commit the image or its source, or create a branch for them.

```sh
resvg --zoom 2 diagram.svg diagram.png
```

If `resvg` is missing, install it with `brew install resvg`. Look at the PNG before using it, and fix labels that collide with lines or overflow their boxes.

## Attach

For a new PR, put `![alt text](./diagram.png)` in the body file where the picture belongs. `gh` uploads the file and rewrites the link:

```sh
gh pr create --title "..." --body-file body.md --attach ./diagram.png
```

For an existing PR, `--body-file` replaces the whole description, so fetch the current one first and edit that. To just add the picture at the end, leave the body out:

```sh
gh pr edit 23 --attach './diagram.png#alt text'
```

Write alt text that states the claim.
