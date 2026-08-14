#!/usr/bin/env bash
# ---------------------------------------------------------------
# Publishes the portfolio to GitHub Pages at mithilesh-7.github.io
#
#   1. Put this script in the SAME folder as index.html
#   2. Create an EMPTY public repo named exactly: mithilesh-7.github.io
#      (github.com/new — no README, no .gitignore, no license)
#   3. Run:  bash publish.sh
# ---------------------------------------------------------------
set -euo pipefail

USER="mithilesh-7"
REPO="${USER}.github.io"
BRANCH="main"

cd "$(dirname "$0")"

echo "==> Checking files"
missing=0
for f in index.html og-image.png llms.txt sitemap.xml robots.txt \
         Mithilesh_Gollapelli_Resume.pdf; do
  if [ -f "$f" ]; then
    printf '    ok    %s\n' "$f"
  else
    printf '    MISS  %s\n' "$f"; missing=1
  fi
done
[ -f photo.jpg ] \
  && echo "    ok    photo.jpg" \
  || echo "    --    photo.jpg (optional; monogram shows without it)"

if [ "$missing" -eq 1 ]; then
  echo
  echo "Some files are missing. Put them all in this folder and re-run."
  exit 1
fi

command -v git >/dev/null 2>&1 || {
  echo "git is not installed. Get it at https://git-scm.com/downloads"; exit 1; }

echo
echo "==> Preparing repository"
[ -d .git ] || git init -q
git symbolic-ref HEAD "refs/heads/${BRANCH}" 2>/dev/null || true

# .nojekyll stops GitHub Pages running Jekyll, which would otherwise
# ignore any file or folder whose name begins with an underscore.
touch .nojekyll

git add -A
if git diff --cached --quiet 2>/dev/null; then
  echo "    nothing new to commit"
else
  git -c user.name="${USER}" \
      -c user.email="${USER}@users.noreply.github.com" \
      commit -q -m "Publish portfolio site"
  echo "    committed"
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "https://github.com/${USER}/${REPO}.git"
else
  git remote add origin "https://github.com/${USER}/${REPO}.git"
fi

echo
echo "==> Pushing to github.com/${USER}/${REPO}"
echo "    If prompted for a password, paste a Personal Access Token"
echo "    (github.com/settings/tokens -> Generate new token (classic)"
echo "     -> tick 'repo' -> copy). GitHub stopped accepting account"
echo "    passwords over https in 2021."
echo
git push -u origin "${BRANCH}"

cat <<EOF

------------------------------------------------------------------
Pushed. Now finish in the browser:

  1. github.com/${USER}/${REPO}/settings/pages
     Source: "Deploy from a branch" -> ${BRANCH} -> / (root) -> Save
     (For a ${USER}.github.io repo this is often already on.)

  2. Wait 1-3 minutes, then open:
       https://${REPO}

  3. Verify three things:
     - the reflectivity figure animates
     - the Resume button downloads the PDF
     - https://${REPO}/og-image.png loads

To update later: edit the files, then run  bash publish.sh  again.
------------------------------------------------------------------
EOF
