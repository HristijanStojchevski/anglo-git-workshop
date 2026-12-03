#!/usr/bin/env bash
# Readiness check for the Anglo American "GitHub for Developers" workshop (macOS / Linux / Git Bash).
# Run:  bash check-ready.sh
fail=0; warn=0
pass() { printf "  \033[32mPASS\033[0m  %-24s %s\n" "$1" "$2"; }
bad()  { printf "  \033[31mFAIL\033[0m  %-24s %s\n" "$1" "$2"; fail=$((fail+1)); }
wrn()  { printf "  \033[33mWARN\033[0m  %-24s %s\n" "$1" "$2"; warn=$((warn+1)); }
inf()  { printf "  INFO  %-24s %s\n" "$1" "$2"; }

if command -v git >/dev/null 2>&1; then
  v=$(git --version | awk '{print $3}'); major=${v%%.*}; rest=${v#*.}; minor=${rest%%.*}
  if [ "$major" -gt 2 ] || { [ "$major" -eq 2 ] && [ "$minor" -ge 40 ]; }; then pass "Git installed" "git $v"; else wrn "Git installed" "git $v is old. Please update to 2.40 or later."; fi
  n=$(git config --global user.name); e=$(git config --global user.email)
  if [ -n "$n" ] && [ -n "$e" ]; then pass "Git identity" "$n <$e>"; else wrn "Git identity" "Not set yet (we do it in class)."; fi
else
  bad "Git installed" "Install Git: https://git-scm.com/downloads"
fi

for h in github.com api.github.com raw.githubusercontent.com octodex.github.com; do
  code=$(curl -s -o /dev/null -I -m 15 -w '%{http_code}' "https://$h")
  if [ "$code" != "000" ]; then pass "Reach $h" "HTTP $code"; else bad "Reach $h" "Blocked, or a proxy is needed (HTTPS_PROXY=${HTTPS_PROXY:-none})"; fi
done

if command -v git >/dev/null 2>&1; then
  tmp=$(mktemp -d)
  if git clone -q --depth 1 https://github.com/WernerRall147/anglo-git-workshop.git "$tmp/c" 2>/tmp/ghcheck.err; then pass "git clone (HTTPS)" "Cloned the class repo"; else bad "git clone (HTTPS)" "$(head -3 /tmp/ghcheck.err)"; fi
  rm -rf "$tmp"
  h=$(git config --get credential.helper); if [ -n "$h" ]; then pass "Credential helper" "$h"; else wrn "Credential helper" "None. Install Git Credential Manager, or use 'gh auth login' (GitHub CLI)."; fi
fi
command -v code >/dev/null 2>&1 && pass "VS Code on PATH" "$(command -v code)" || inf "VS Code on PATH" "Optional. Any editor works."

echo
if [ $fail -gt 0 ]; then echo "Something failed ❌  Share this output with your IT team or a workshop helper.";
elif [ $warn -gt 0 ]; then echo "Some warnings ⚠️  You can join. Fix the warnings if you can.";
else echo "All green ✅  You're ready for the workshop."; fi
echo "Last step: sign in at https://github.com and confirm you can open https://github.com/WernerRall147/anglo-git-workshop"
