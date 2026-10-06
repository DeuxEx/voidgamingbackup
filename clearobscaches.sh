
if pgrep "steam" > /dev/null; then
	echo "Closing steam..."
	pkill -x "steam"
	sleep 2
fi

echo "clearing steam shader and runtime caches..."

rm -rf ~/.steam/root/shadercache
rm -rf ~/.steam/root/ubuntu12_32/steam-runtime*
rm -rf ~/.steam/root/ubuntu12_64/steam-runtime*
dkms status
