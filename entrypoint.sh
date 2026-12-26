#!/bin/bash

echo "================="

git config --global user.name "${GITHUB_ACTION}"
git config --global user.name "${INPUT_EMAIL}"
git config --global --add safe.directory /github/workspace

python3 /urs/bin/feed.py

git add -A && git commit -m "Update feed"

git push --set-upstream origin main

echo "================="
