#\!/bin/zsh
echo "Starting test..."
(brew-weekly-update &) & 
BGPID=$\!
echo "Background process started with PID: $BGPID"
sleep 1
echo "Killing background process..."
kill $BGPID 2>/dev/null || echo "Process already completed"
echo "Test complete - no errors should appear"
