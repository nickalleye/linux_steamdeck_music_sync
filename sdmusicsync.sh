#!/bin/bash
# ==========================================================
# sync_music.sh
# Version: 1.0.0
#
# CHANGELOG
# ---------
# 1.0.0 - Initial version
# ==========================================================

SOURCE="/home/user/music/" #your linux desktop music folder path
DEST="/media/user/SDcard/music/" #your steam deck music folder path
LOG_FILE="/home/user/music/sync_music.log" #your desired log file location path
TMP_OUTPUT=$(mktemp)
RUN_ID=$(date '+%Y-%m-%d_%H-%M-%S')

# --- Main ---
{
echo "========================================="
echo " sync_music.sh — launching #$RUN_ID"
echo " Source:  $SOURCE"
echo " Destination: $DEST"
echo "========================================="
} | tee -a "$LOG_FILE"

# --- Synchronization ---
rsync -avh --delete --itemize-changes "$SOURCE" "$DEST" 2>&1 | tee -a "$LOG_FILE" | tee "$TMP_OUTPUT"
RSYNC_EXIT=${PIPESTATUS[0]}

# --- Logging ---
COPIED=$(grep -c '^>f' "$TMP_OUTPUT" || true)
DELETED=$(grep -c '^\*deleting' "$TMP_OUTPUT" || true)
UPDATED=$(grep -c '^>f.*s' "$TMP_OUTPUT" || true)

SUMMARY="
=========================================
📊 Sync Log ($RUN_ID)
=========================================
Copied/Added:        $COPIED
Removed:             $DELETED
Updated:             $UPDATED
Rsync return code:   $RSYNC_EXIT
=========================================
"

echo "$SUMMARY" | tee -a "$LOG_FILE"

# TMP file cleanup
rm -f "$TMP_OUTPUT"
