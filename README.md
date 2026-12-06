## ⚠️DISCLAIMER - VIBECODE WARNING⚠️

I have a very limited scripting experience. This script was created by DeepSeek with my prompts. I merely tested it and suggested improvements. 

# Linux Steam Deck music sync

Synchronizes your local music on a linux OS desktop with your Steam Deck SD card, updating files if they have been moved / deleted / modified. Preserves the folder structure. 

# Requirements

- Linux OS (I used Mint, not sure about non-deb systems)
- Steam Deck with a MicroSD card
- properly organized and consistent music library on your desktop

# Setup Guide

1) Safely eject the SD card from your Steam Deck and insert it into your desktop's card reader
2) Place the lsms.sh file into some folder on your Linux OS desktop, for example /home/<user>/
3) Open it in any text editor and replace the basic paths with the proper ones (lines 9 - 11)
4) Save the file
5) Right click on the folder with this script and click "open in terminal"
6) Type ./sdmusicsync.sh in the terminal window
7) Check the log file to see if everything went fine (or just open the SD folder)
8) Safely eject the SD card from your desktop's card reader and insert it into your Steam Deck
