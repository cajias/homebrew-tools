#\!/bin/zsh
echo "Shell session starting..."
echo "You should only see this message and 'Shell session complete'"
# Run the weekly update script in the background
brew-weekly-update &
echo "Shell session complete"
