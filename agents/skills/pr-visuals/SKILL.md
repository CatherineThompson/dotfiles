---
name: pr-visuals
description: Create a diagram and attach it to a GitHub pull request. Use when a PR changes architecture, infrastructure, data flow, or anything else a reviewer would grasp faster from a picture. Not needed for small or local changes.
---

# PR visuals

Draw a hand-written SVG, render it to PNG, and attach it with `gh`. Never use Mermaid.

## Draw

- Choose the coordinates yourself, with a `viewBox` about 960 wide and text 13px or larger.
- Make one claim per picture, and show the mechanism rather than boxes with names.
- Label the arrows ("sends logs :9428") and put labels on the marks themselves. Skip the legend unless an encoding repeats.
- Paint a solid background so it reads in GitHub's light and dark themes.
- Wrap the SVG in an HTML page that loads its fonts from Google Fonts.

Start from [example-diagram.html](example-diagram.html), which shows the style.

## Render

Work in a temp folder. Never commit the image or its source, or create a branch for them.

```sh
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless \
  --screenshot="$PWD/diagram.png" --window-size=960,520 \
  --force-device-scale-factor=2 diagram.html
```

Match `--window-size` to the viewBox. Look at the PNG before using it, and fix labels that collide with lines or overflow their boxes.

## Attach

Put `![alt text](./diagram.png)` in the body file where the picture belongs. `gh` uploads the file and rewrites the link:

```sh
gh pr create --title "..." --body-file body.md --attach './diagram.png#alt text'
```

`gh pr edit` and `gh pr comment` take `--attach` too. Write alt text that says what the picture shows.
