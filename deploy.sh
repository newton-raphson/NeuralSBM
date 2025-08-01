#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

# Run the build command
npm run build

# Ensure the destination directory exists
DEST_DIR="baskargroup.bitbucket.io"
# mkdir -p $DEST_DIR

# Move the contents of the build folder to the destination directory
rsync -av --delete build/ $DEST_DIR/

# Change directory to the destination directory
cd $DEST_DIR

# Add, commit, and push changes to the Git repository
git add .
git commit -m "deployed_from_local"
git push

# Print a success message
echo "Deployment completed successfully!"

