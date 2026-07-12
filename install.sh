#!/usr/bin/env bash
# התקנת סקיל "מסע לקוח" ל-Claude Code
# שימוש: curl -fsSL https://raw.githubusercontent.com/talbs1988-dotcom/customer-journey-skill/main/install.sh | bash
set -euo pipefail

SKILL_NAME="customer-journey-builder"
SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"
RAW_URL="https://raw.githubusercontent.com/talbs1988-dotcom/customer-journey-skill/main/customer-journey-builder/SKILL.md"

echo ""
echo "מתקין את סקיל \"מסע לקוח\"..."

mkdir -p "$SKILL_DIR"
curl -fsSL "$RAW_URL" -o "$SKILL_DIR/SKILL.md"

if [ -s "$SKILL_DIR/SKILL.md" ]; then
  echo ""
  echo "✅ הסקיל הותקן בהצלחה!"
  echo ""
  echo "מה עכשיו:"
  echo "1. פותחים את Claude Code בתיקיית העסק"
  echo "2. כותבים: תבנה לי מסע לקוח"
  echo ""
else
  echo "❌ משהו השתבש בהורדה. אפשר לנסות שוב, או להתקין ידנית מהמדריך."
  exit 1
fi
