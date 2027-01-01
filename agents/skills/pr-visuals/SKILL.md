---
name: pr-visuals
description: Write pull request descriptions and review comments that a reviewer who wasn't in on the change understands quickly — a hand-drawn SVG diagram rendered to PNG and attached with gh when the change has shape, a focused description, and line comments on the key points. Use whenever opening or updating a pull request.
---

# PR visuals

Readers are software experts who weren't in on the change. Give them the intent, a picture when it helps, and notes beside the lines that need them.

Repo rules win: keep any wording the repo's own CLAUDE.md requires (for example `Request: #N` in the homelab repo).

## 1. Decide whether to draw

Draw when the PR changes architecture, infrastructure, data flow, or anything that reads better as a picture: before/after, who talks to whom, what crosses a boundary. Skip it for small or local changes.

## 2. Make the diagram

Hand-written SVG, rendered to PNG. **Never Mermaid.**

- Choose the coordinates yourself. `viewBox` about 960 wide; text 13px or larger at that scale.
- One claim per picture. Show the mechanism, not boxes with names.
- Label the arrows ("sends logs :9428", not bare lines) and put labels on the marks themselves. No legend unless an encoding repeats.
- Paint a solid background rect so it reads in both GitHub light and dark themes.
- Wrap the SVG in an HTML page that loads fonts from Google Fonts.
- Render at 2× with headless Chrome (rsvg, resvg and inkscape aren't installed), matching `--window-size` to the viewBox:

  ```sh
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless \
    --screenshot="$PWD/diagram.png" --window-size=960,520 \
    --force-device-scale-factor=2 diagram.html
  ```

- Look at the PNG before using it: fix labels that collide with lines or borders, and text that overflows its box.
- Keep the SVG/HTML and PNG in a temp folder, not the repo. Never commit the image and never create a branch for it.

[example-diagram.html](example-diagram.html) shows the style: three nodes each with a collector reading `/var/log/pods`, labelled arrows to one VictoriaLogs pod, a dashed coral NetworkPolicy fence, Grafana allowed and "any other pod" blocked. Copy it as a starting point.

## 3. Attach it with gh

`gh pr create`, `gh pr edit`, `gh pr comment` and `gh pr review` (and the issue equivalents) take `--attach '<file>#<alt text>'`. Write `![alt](./diagram.png)` in the body file where the picture belongs; gh uploads the file and rewrites the link.

```sh
gh pr create --title "..." --body-file body.md --attach './diagram.png#Collectors on each node send logs to VictoriaLogs behind a NetworkPolicy'
```

Always write real alt text: what the picture claims, not "diagram".

## 4. The description

1. The intent, in one sentence.
2. The diagram, if there is one.
3. Only what a reviewer needs: what changed and why, the decisions and their trade-offs, and what was checked.

Use a table or a short numbered flow instead of prose wherever that is clearer.

## 5. Line comments, like an annotated walkthrough

After opening the PR, post one review with a short note beside each line that needs one:

```sh
gh api repos/{owner}/{repo}/pulls/{n}/reviews --input review.json
```

```json
{
  "event": "COMMENT",
  "comments": [
    {"path": "components/logs/kustomization.yaml", "line": 42, "side": "RIGHT",
     "body": "Replaces the chart's default host mounts, which include all of `/var/lib` (the k3s token and keys). Only `/var/log` is mounted, read-only."}
  ]
}
```

For a range, add `start_line` (and `start_side`). Comment only where the code alone doesn't make the point:

- security boundaries: network policies, permissions, mounts, auth
- defaults that were overridden, and why
- surprising values or limits, and the reason for the number
- subtle semantics a reviewer could misread (in a Kubernetes NetworkPolicy `from:` list, selectors under one `-` must all match, while a new `-` is a separate way in)
- anything that ties back to a requirement in the issue

Don't explain what the code plainly says. Aim for about 3–8 comments, each 1–3 sentences, leading with the point. Tone examples:

- "The 8 GiB cap matters because `local-path` doesn't stop a volume growing past its size: without it, logs could fill the node's disk."
- "Tolerates every taint, so the server node's logs are collected too."
- "Same dash: a pod must be Grafana *and* in `monitoring`. The collector rule below is a new dash, so it's a second way in."

`gh api` has no `--attach`, so line comments are text and short code only. A second diagram goes in a normal `gh pr comment --attach`.
