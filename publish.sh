#!/bin/bash
# Run this once after creating the GitHub repo.
# Usage: ./publish.sh YOUR_GITHUB_USERNAME

set -e

if [ -z "$1" ]; then
  echo "Usage: ./publish.sh YOUR_GITHUB_USERNAME"
  exit 1
fi

USERNAME=$1
REPO="claude-skills"

# Update YOUR_USERNAME placeholders in all files
echo "Updating username to: $USERNAME"
find . -name "*.md" -not -path './.git/*' -exec \
  sed -i '' "s/YOUR_USERNAME/$USERNAME/g" {} \;

# Stage the updated files
git add -A
git diff --cached --stat

# Commit if there are changes
if ! git diff --cached --quiet; then
  git commit -m "Set GitHub username to $USERNAME"
fi

# Add remote and push
git remote add origin "https://github.com/$USERNAME/$REPO.git" 2>/dev/null || \
  git remote set-url origin "https://github.com/$USERNAME/$REPO.git"

echo ""
echo "Ready to push to: https://github.com/$USERNAME/$REPO"
echo ""
echo "Make sure you've created the repo on GitHub first:"
echo "  https://github.com/new  (name it: $REPO, set to public)"
echo ""
read -p "Push now? [y/N] " confirm
if [[ $confirm == [yY] ]]; then
  git push -u origin main
  echo ""
  echo "Done! Your skills are live at:"
  echo "  https://github.com/$USERNAME/$REPO"
  echo ""
  echo "One-line install for others:"
  echo "  curl -o ~/.claude/commands/naval.md https://raw.githubusercontent.com/$USERNAME/$REPO/main/commands/naval.md"
fi
