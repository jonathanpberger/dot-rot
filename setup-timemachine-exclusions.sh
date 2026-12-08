#!/usr/bin/env bash
# ABOUTME: Applies Time Machine exclusions for dev artifact dirs (node_modules, target, caches).
# ABOUTME: Re-run any time a new repo is cloned or worktree created to keep TM fast.

set -euo pipefail

# Requires Full Disk Access for Terminal:
# System Settings → Privacy & Security → Full Disk Access → add Terminal.app

echo "Applying system-level exclusions..."
for dir in \
  ~/Library/Developer \
  ~/Library/Caches \
  ~/.cache \
  ~/.npm \
  ~/.bun \
  ~/.ollama \
  ~/.cargo; do
  expanded="${dir/#\~/$HOME}"
  if [ -d "$expanded" ]; then
    sudo tmutil addexclusion -p "$expanded"
    echo "  excluded: $expanded"
  fi
done

echo "Excluding node_modules and target dirs in ~/workspace..."
find ~/workspace -name node_modules -type d -prune -exec sudo tmutil addexclusion -p {} \;
find ~/workspace -name target -type d -prune -exec sudo tmutil addexclusion -p {} \;

echo "Excluding node_modules and target dirs in worktrees..."
WORKTREE_ROOTS=(
  ~/workspace/dw-agent-skills/.claude/worktrees
  ~/workspace/td-edge.retired/.claude/worktrees
  ~/workspace/td-tailor.retired/.claude/worktrees
  ~/workspace/avis-rails-app-generator/.claude/worktrees
  ~/workspace/operator-ios-app/.claude/worktrees
  ~/workspace/maximoff/.claude/worktrees
  ~/workspace/td-core.retired/.claude/worktrees
  ~/workspace/td-meta.retired/.claude/worktrees
  ~/workspace/td-training.retired/.claude/worktrees
  ~/workspace/tuxedodrive/td-edge/.claude/worktrees
  ~/workspace/tuxedodrive/td-meta/.claude/worktrees
  ~/workspace/tuxedodrive/td-training/.claude/worktrees
  ~/workspace/tuxedodrive/td-core/.claude/worktrees
  ~/workspace/tuxedodrive/td-status/.claude/worktrees
  ~/workspace/tuxedodrive/td-tailor/.claude/worktrees
)

for wt in "${WORKTREE_ROOTS[@]}"; do
  expanded="${wt/#\~/$HOME}"
  if [ -d "$expanded" ]; then
    find "$expanded" -name node_modules -type d -prune -exec sudo tmutil addexclusion -p {} \;
    find "$expanded" -name target -type d -prune -exec sudo tmutil addexclusion -p {} \;
  fi
done

echo "Done. Verify a sample:"
echo "  tmutil isexcluded ~/.cargo"
echo "  tmutil isexcluded ~/workspace/tuxedodrive/td-edge/node_modules"
