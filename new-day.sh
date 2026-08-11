#!/bin/bash
# Usage: ./new-day.sh 5
# Creates day-05 folder (if not already there) with the standard template, and stages it for git.

DAY=$1
if [ -z "$DAY" ]; then
  echo "Usage: ./new-day.sh <day_number>"
  exit 1
fi

PADDED=$(printf "%02d" "$DAY")
FOLDER="day-$PADDED"

if [ -d "$FOLDER" ]; then
  echo "$FOLDER already exists."
else
  mkdir "$FOLDER"
  cat > "$FOLDER/README.md" << README
# Day $PADDED: [هيتحدد بعد المحاضرة]

## 📅 التاريخ
- 

## 🎯 موضوع اليوم
- 

## 📚 أهم المفاهيم
- 

## 💻 التطبيق العملي
شوف \`notebook.ipynb\`

## 📝 ملاحظاتي
- 

## ❓ أسئلة عايز أرجعلها
- 
README
  cat > "$FOLDER/notebook.ipynb" << 'NB'
{
 "cells": [
  {"cell_type": "markdown", "metadata": {}, "source": ["# Practice"]},
  {"cell_type": "code", "execution_count": null, "metadata": {}, "outputs": [], "source": []}
 ],
 "metadata": {"kernelspec": {"display_name": "Python 3", "language": "python", "name": "python3"}, "language_info": {"name": "python", "version": "3.10"}},
 "nbformat": 4,
 "nbformat_minor": 5
}
NB
  echo "Created $FOLDER"
fi

git add "$FOLDER" 2>/dev/null
echo "Fill in $FOLDER/README.md and notebook.ipynb, then run:"
echo "  git commit -m \"Day $PADDED: <topic>\" && git push"
