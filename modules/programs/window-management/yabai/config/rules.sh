# Standard positions (mirror `skhd` float-snap vocabulary)
readonly GRID_BASE="12:12"
readonly CENTER="$GRID_BASE:2:1:8:10"

yabai --message rule --add manage=off grid="$CENTER" \
	app="^(System Settings|Activity Monitor|Disk Utility|Archive Utility)$"
yabai --message rule --add manage=off grid="$CENTER" \
	app="^(Calculator|Dictionary)$"
yabai --message rule --add manage=off \
	app="^Finder$" title="^Trash$"
yabai --message rule --add manage=off grid="$CENTER" \
	app="^(QuickTime Player|FaceTime)$"
yabai --message rule --add manage=off grid="$CENTER" \
	app="^Mail$"

yabai --message rule --add manage=off grid="$CENTER" \
	app="^(IINA|HandBrake)$"
yabai --message rule --add manage=off grid="$CENTER" \
	app="^(Pearcleaner|Parachute Backup|Blackmagic Disk Speed Test)$"
yabai --message rule --add manage=off grid="$CENTER" \
	app="^(Docker Desktop|Transmission|Hyperduck|Codepoint)$"
yabai --message rule --add manage=off grid="$CENTER" \
	app="^(iD|Insta360 Link Controller|Ukelele)$"
yabai --message rule --add manage=off grid="$CENTER" \
	app="^(WireGuard|Ledger Wallet)$"

yabai --message rule --add manage=off \
	app="^Google Chrome$" title="^Meet - "
yabai --message rule --add manage=off \
	app="^Slack$" title="^Huddle:\s.+$"

yabai --message rule --apply
