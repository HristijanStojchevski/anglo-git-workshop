"""Checks a class-gallery pull request: one file, _slides/<your-login>.md, with a caption and a known image."""
import os
import re
import subprocess
import sys

author = os.environ["AUTHOR"]
base, head = os.environ["BASE_SHA"], os.environ["HEAD_SHA"]
problems = []

images = {}
with open("_data/images.yml", encoding="utf-8") as f:
    for line in f:
        m = re.match(r"^([a-z0-9-]+):\s*(\S+)", line)
        if m:
            images[m.group(1)] = m.group(2)

diff = subprocess.run(["git", "diff", "--name-status", f"{base}...{head}"],
                      capture_output=True, text=True, check=True).stdout.split("\n")
changes = [l.split("\t") for l in diff if l.strip()]
expected = f"_slides/{author}.md"

if not changes:
    problems.append("This pull request doesn't change any files.")
for parts in changes:
    status, path = parts[0], parts[-1]
    if path.lower() != expected.lower():
        problems.append(f"`{path}` shouldn't be in this pull request. Only change `{expected}`.")
    elif status.startswith("D"):
        problems.append(f"`{path}` is being deleted. Your slide should be added or edited.")

slide_path = next((p[-1] for p in changes if p[-1].lower() == expected.lower() and not p[0].startswith("D")), None)
if slide_path is None and not any("shouldn't" in p for p in problems):
    problems.append(f"Couldn't find your slide. The file must be named exactly `{expected}` (your GitHub username).")

if slide_path:
    text = subprocess.run(["git", "show", f"{head}:{slide_path}"], capture_output=True, text=True).stdout
    fm = re.match(r"^\ufeff?---\s*\n(.*?)\n---\s*(\n|$)", text, re.S)
    if not fm:
        problems.append("The slide must start with a `---` line, then `caption:` and `image:` lines, then a closing `---` line.")
    else:
        fields = dict(re.findall(r"^(\w+):\s*(.*?)\s*$", fm.group(1), re.M))
        caption = fields.get("caption", "").strip().strip('"').strip("'")
        image = fields.get("image", "").strip().strip('"').strip("'")
        if not caption:
            problems.append("Add a caption, e.g. `caption: \"My caption\"`.")
        elif len(caption) > 140:
            problems.append(f"Your caption is {len(caption)} characters. Keep it to 140 or fewer.")
        if image not in images:
            problems.append(f"`image: {image or '(empty)'}` isn't on the list. Pick a name from images.html, e.g. `image: minertocat`.")

summary = os.environ.get("GITHUB_STEP_SUMMARY")
lines = ["## Slide check", ""]
if problems:
    lines += [f"- ❌ {p}" for p in problems] + ["", "Fix these on your branch and push again (or edit the file on GitHub). The check re-runs automatically."]
    for p in problems:
        print(f"::error::{p}")
else:
    lines += [f"✅ Looks great, @{author}! A reviewer will merge it into the class gallery shortly."]
    print("Slide is valid.")
if summary:
    with open(summary, "a", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
sys.exit(1 if problems else 0)
