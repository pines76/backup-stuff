#!/bin/bash

# Set the source folders to back up
SOURCE_FOLDERS=(
    "$HOME/Desktop/"
    "$HOME/Music/"
    "$HOME/Videos/"
    "$HOME/scrapbook/"
    "$HOME/automation/"
    "$HOME/funny videos/"
    "$HOME/Downloads/"
    "$HOME/Documents/"
    "$HOME/Pictures/"
"/$HOME/bookmarks/"
)

# Set the backup destination (USB mount point)
DESTINATION="/media/k/backup/"

# Create the backup directory if it doesn't exist
mkdir -p "$DESTINATION"

# Loop through each source folder and perform the backup
for folder in "${SOURCE_FOLDERS[@]}"; do
    if [ -d "$folder" ]; then
        # Get the folder name without the path
        folder_name=$(basename "$folder")

        # Create a destination folder for this specific folder if it doesn't exist
        mkdir -p "$DESTINATION/$folder_name"

        # Use rsync to back up the folder
        rsync -av --delete "$folder/" "$DESTINATION/$folder_name/"

        echo "Backed up $folder to $DESTINATION/$folder_name/"
    else
        echo "Warning: Folder $folder does not exist!"
    fi
done

echo "Backup completed."

