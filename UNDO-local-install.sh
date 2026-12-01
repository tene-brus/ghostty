#!/usr/bin/env bash
# Remove the local smooth-scroll build of Ghostty and its launcher overrides
# from ~/.local, so the distro package (/usr/bin/ghostty) is used again.
# Running ghostty processes are not touched.
set -euo pipefail
P="$HOME/.local"
while read -r f; do
  rm -f -- "$P/$f"
done <<'LIST'
bin/ghostty
include/ghostty/vt/allocator.h
include/ghostty/vt/build_info.h
include/ghostty/vt/color.h
include/ghostty/vt/color_scheme.h
include/ghostty/vt/device.h
include/ghostty/vt/focus.h
include/ghostty/vt/formatter.h
include/ghostty/vt/grid_ref.h
include/ghostty/vt/grid_ref_tracked.h
include/ghostty/vt.h
include/ghostty/vt/io.h
include/ghostty/vt/key/encoder.h
include/ghostty/vt/key/event.h
include/ghostty/vt/key.h
include/ghostty/vt/kitty_graphics.h
include/ghostty/vt/modes.h
include/ghostty/vt/mouse/encoder.h
include/ghostty/vt/mouse/event.h
include/ghostty/vt/mouse.h
include/ghostty/vt/osc.h
include/ghostty/vt/paste.h
include/ghostty/vt/point.h
include/ghostty/vt/render.h
include/ghostty/vt/screen.h
include/ghostty/vt/search.h
include/ghostty/vt/selection.h
include/ghostty/vt/sgr.h
include/ghostty/vt/size_report.h
include/ghostty/vt/snapshot.h
include/ghostty/vt/style.h
include/ghostty/vt/sys.h
include/ghostty/vt/terminal.h
include/ghostty/vt/types.h
include/ghostty/vt/unicode.h
include/ghostty/vt/wasm.h
lib/libghostty-vt.a
lib/libghostty-vt.so.0.1.0
share/applications/com.mitchellh.ghostty.desktop
share/bash-completion/completions/ghostty.bash
share/bat/syntaxes/ghostty.sublime-syntax
share/dbus-1/services/com.mitchellh.ghostty.service
share/fish/vendor_completions.d/ghostty.fish
share/ghostty/shell-integration/bash/bash-preexec.sh
share/ghostty/shell-integration/bash/ghostty.bash
share/ghostty/shell-integration/elvish/lib/ghostty-integration.elv
share/ghostty/shell-integration/fish/vendor_conf.d/ghostty-shell-integration.fish
share/ghostty/shell-integration/nushell/vendor/autoload/ghostty.nu
share/ghostty/shell-integration/zsh/ghostty-integration
share/ghostty/shell-integration/zsh/.zshenv
share/ghostty/themes/0x96f
share/ghostty/themes/12-bit Rainbow
share/ghostty/themes/13th Floor
share/ghostty/themes/3024 Day
share/ghostty/themes/3024 Night
share/ghostty/themes/5150 Mode
share/ghostty/themes/Aardvark Blue
share/ghostty/themes/Aardvark Ink
share/ghostty/themes/Abandoned
share/ghostty/themes/Abernathy
share/ghostty/themes/Acid Lime
share/ghostty/themes/Adobe Moon
share/ghostty/themes/Adventure
share/ghostty/themes/Adventure Time
share/ghostty/themes/Adwaita
share/ghostty/themes/Adwaita Dark
share/ghostty/themes/Afterglow
share/ghostty/themes/After Hours
share/ghostty/themes/Afterimage
share/ghostty/themes/Agave Dusk
share/ghostty/themes/Aizen Dark
share/ghostty/themes/Aizen Light
share/ghostty/themes/Alabaster
share/ghostty/themes/Alien Blood
share/ghostty/themes/Amber CRT Retro
share/ghostty/themes/Analyzed Dark
share/ghostty/themes/Analyzed Light
share/ghostty/themes/Andromeda
share/ghostty/themes/Apple Classic
share/ghostty/themes/Apple System Colors
share/ghostty/themes/Apple System Colors Light
share/ghostty/themes/Arcoiris
share/ghostty/themes/Ardoise
share/ghostty/themes/Argonaut
share/ghostty/themes/Arizona Monsoon
share/ghostty/themes/Arthur
share/ghostty/themes/Atelier Sulphurpool
share/ghostty/themes/Atlas Ragnarok
share/ghostty/themes/Atom
share/ghostty/themes/Atom One Dark
share/ghostty/themes/Atom One Light
share/ghostty/themes/Aubade
share/ghostty/themes/Aura
share/ghostty/themes/Aura Dark
share/ghostty/themes/Aurora
share/ghostty/themes/Aurora Drift
share/ghostty/themes/Autumn After Dark
share/ghostty/themes/Ayu
share/ghostty/themes/Ayu Light
share/ghostty/themes/Ayu Mirage
share/ghostty/themes/Aztec Sunset
share/ghostty/themes/Banana Blueberry
share/ghostty/themes/Barrel Cactus
share/ghostty/themes/base16-icy
share/ghostty/themes/Batman
share/ghostty/themes/Belafonte Day
share/ghostty/themes/Belafonte Night
share/ghostty/themes/Belfry
share/ghostty/themes/Birds Of Paradise
share/ghostty/themes/Black Box Recorder
share/ghostty/themes/Black Cat
share/ghostty/themes/Black Metal
share/ghostty/themes/Black Metal (Bathory)
share/ghostty/themes/Black Metal (Burzum)
share/ghostty/themes/Black Metal (Dark Funeral)
share/ghostty/themes/Black Metal (Gorgoroth)
share/ghostty/themes/Black Metal (Immortal)
share/ghostty/themes/Black Metal (Khold)
share/ghostty/themes/Black Metal (Marduk)
share/ghostty/themes/Black Metal (Mayhem)
share/ghostty/themes/Black Metal (Nile)
share/ghostty/themes/Black Metal (Venom)
share/ghostty/themes/Blazer
share/ghostty/themes/Blood Moon
share/ghostty/themes/Blue Berry Pie
share/ghostty/themes/Blue Dolphin
share/ghostty/themes/Blue Matrix
share/ghostty/themes/Blueprint
share/ghostty/themes/Bluloco Dark
share/ghostty/themes/Bluloco Light
share/ghostty/themes/Bone Yard
share/ghostty/themes/Borland
share/ghostty/themes/Box
share/ghostty/themes/branch
share/ghostty/themes/Breadog
share/ghostty/themes/Breeze
share/ghostty/themes/Bright Lights
share/ghostty/themes/Broadcast
share/ghostty/themes/Brogrammer
share/ghostty/themes/Builtin Dark
share/ghostty/themes/Builtin Light
share/ghostty/themes/Builtin Pastel Dark
share/ghostty/themes/Builtin Tango Dark
share/ghostty/themes/Builtin Tango Light
share/ghostty/themes/C64
share/ghostty/themes/Cactus Bloom
share/ghostty/themes/Calamity
share/ghostty/themes/Caliche
share/ghostty/themes/Callie
share/ghostty/themes/Callie Light
share/ghostty/themes/Candlelight
share/ghostty/themes/Candy Corn
share/ghostty/themes/Canyon Shadow
share/ghostty/themes/Canyon Walnut
share/ghostty/themes/Carbonfox
share/ghostty/themes/Carbon Paper
share/ghostty/themes/Cassette Tape
share/ghostty/themes/Catppuccin Frappe
share/ghostty/themes/Catppuccin Latte
share/ghostty/themes/Catppuccin Macchiato
share/ghostty/themes/Catppuccin Mocha
share/ghostty/themes/Catthode
share/ghostty/themes/CGA
share/ghostty/themes/Chalk
share/ghostty/themes/Chalkboard
share/ghostty/themes/Challenger Deep
share/ghostty/themes/Charcoal
share/ghostty/themes/Chester
share/ghostty/themes/Cholla
share/ghostty/themes/Ciapre
share/ghostty/themes/Citrus Ink
share/ghostty/themes/Citruszest
share/ghostty/themes/Claude
share/ghostty/themes/Claude Dark
share/ghostty/themes/Claude Light
share/ghostty/themes/Clear Dark
share/ghostty/themes/Clear Light
share/ghostty/themes/Clockwork Gold
share/ghostty/themes/CLRS
share/ghostty/themes/Clu
share/ghostty/themes/Cobalt2
share/ghostty/themes/Cobalt Neon
share/ghostty/themes/Cobalt Next
share/ghostty/themes/Cobalt Next Dark
share/ghostty/themes/Cobalt Next Minimal
share/ghostty/themes/Cobweb
share/ghostty/themes/Coffee Theme
share/ghostty/themes/Cold Storage
share/ghostty/themes/Cool Night
share/ghostty/themes/Copper Canyon
share/ghostty/themes/Count Terminal
share/ghostty/themes/Crayon Pony Fish
share/ghostty/themes/CRT Afterglow
share/ghostty/themes/CRT Amber
share/ghostty/themes/Crypt Keeper
share/ghostty/themes/Crystal Ball
share/ghostty/themes/Cursed VHS
share/ghostty/themes/Cursor Dark
share/ghostty/themes/Cursor Light
share/ghostty/themes/Cutie Pro
share/ghostty/themes/Cyberdyne
share/ghostty/themes/Cyberpunk
share/ghostty/themes/cyberpunk-icy
share/ghostty/themes/Cyberpunk Scarlet Protocol
share/ghostty/themes/Dalton Dark
share/ghostty/themes/Dark+
share/ghostty/themes/Dark 2026
share/ghostty/themes/Darkermatrix
share/ghostty/themes/Darkmatrix
share/ghostty/themes/Dark Modern
share/ghostty/themes/Dark Pastel
share/ghostty/themes/Darkside
share/ghostty/themes/datum (dark)
share/ghostty/themes/datum (light)
share/ghostty/themes/Dawnfox
share/ghostty/themes/Daybreak
share/ghostty/themes/Daybreaker
share/ghostty/themes/Dayfox
share/ghostty/themes/Dead Letter Office
share/ghostty/themes/Deep
share/ghostty/themes/Deep Current
share/ghostty/themes/Desert
share/ghostty/themes/Desert Bloom
share/ghostty/themes/Desert Moon
share/ghostty/themes/Desert Morning
share/ghostty/themes/Desert Rose
share/ghostty/themes/Desert Thunder
share/ghostty/themes/Detroit After Dark
share/ghostty/themes/Detuned
share/ghostty/themes/Diary of a Lunatic
share/ghostty/themes/Dimidium
share/ghostty/themes/Dimmed Monokai
share/ghostty/themes/Django
share/ghostty/themes/Django Reborn Again
share/ghostty/themes/Django Smooth
share/ghostty/themes/Dogxi Misty
share/ghostty/themes/Doom One
share/ghostty/themes/Doom Peacock
share/ghostty/themes/Dot Gov
share/ghostty/themes/Dracula
share/ghostty/themes/Dracula+
share/ghostty/themes/Dracula+ High Contrast
share/ghostty/themes/Dream Onward
share/ghostty/themes/Driftwood
share/ghostty/themes/Duckbones
share/ghostty/themes/Duotone Dark
share/ghostty/themes/Duskfox
share/ghostty/themes/Earl Grey
share/ghostty/themes/Earthsong
share/ghostty/themes/Eclipse
share/ghostty/themes/Ectoplasm
share/ghostty/themes/Eight Hundred
share/ghostty/themes/Electric Voodoo
share/ghostty/themes/Electron Highlighter
share/ghostty/themes/Electron Highlighter Day
share/ghostty/themes/Elegant
share/ghostty/themes/Elemental
share/ghostty/themes/Elementary
share/ghostty/themes/Embark
share/ghostty/themes/Ember
share/ghostty/themes/Emberglass
share/ghostty/themes/Ember Peak
share/ghostty/themes/Embers Dark
share/ghostty/themes/Emerald Synth
share/ghostty/themes/ENCOM
share/ghostty/themes/Espresso
share/ghostty/themes/Espresso Libre
share/ghostty/themes/Eventide
share/ghostty/themes/Everblush
share/ghostty/themes/Everforest Dark Hard
share/ghostty/themes/Everforest Dark Med
share/ghostty/themes/Everforest Dark Soft
share/ghostty/themes/Everforest Light Hard
share/ghostty/themes/Everforest Light Med
share/ghostty/themes/Everforest Light Soft
share/ghostty/themes/Evergreen
share/ghostty/themes/EVH FrankenTone
share/ghostty/themes/eyesclosed
share/ghostty/themes/Fahrenheit
share/ghostty/themes/Fairyfloss
share/ghostty/themes/Farmhouse Dark
share/ghostty/themes/Farmhouse Light
share/ghostty/themes/Fideloper
share/ghostty/themes/Firefly Traditional
share/ghostty/themes/Firefox Dev
share/ghostty/themes/Firewatch
share/ghostty/themes/Fish Tank
share/ghostty/themes/Flat
share/ghostty/themes/Flatland
share/ghostty/themes/Flexoki Dark
share/ghostty/themes/Flexoki Light
share/ghostty/themes/Floraverse
share/ghostty/themes/Forest Blue
share/ghostty/themes/Forged in Steel
share/ghostty/themes/Forge Ember
share/ghostty/themes/Framer
share/ghostty/themes/Front End Delight
share/ghostty/themes/Frostbyte
share/ghostty/themes/Frostline
share/ghostty/themes/Fun Forrest
share/ghostty/themes/Galaxy
share/ghostty/themes/Galizur
share/ghostty/themes/Ghost Circuit
share/ghostty/themes/Ghostty Default Style Dark
share/ghostty/themes/Gilded-Forest-Dark
share/ghostty/themes/GitHub
share/ghostty/themes/GitHub Dark
share/ghostty/themes/GitHub Dark Colorblind
share/ghostty/themes/GitHub Dark Default
share/ghostty/themes/GitHub Dark Dimmed
share/ghostty/themes/GitHub Dark High Contrast
share/ghostty/themes/GitHub Light Colorblind
share/ghostty/themes/GitHub Light Default
share/ghostty/themes/GitHub Light High Contrast
share/ghostty/themes/GitLab Dark
share/ghostty/themes/GitLab Dark Grey
share/ghostty/themes/GitLab Light
share/ghostty/themes/Glacier
share/ghostty/themes/Gleam
share/ghostty/themes/Gleam Classic
share/ghostty/themes/Golden Mischief
share/ghostty/themes/Golden Retriever Cream
share/ghostty/themes/Golden Retriever Honey
share/ghostty/themes/Golden Retriever Red
share/ghostty/themes/Grape
share/ghostty/themes/Graphite
share/ghostty/themes/Grass
share/ghostty/themes/Graveyard Shift
share/ghostty/themes/Great Pumpkin
share/ghostty/themes/Green Phosphor CRT
share/ghostty/themes/Green Screen
share/ghostty/themes/Grey Green
share/ghostty/themes/Grok Day
share/ghostty/themes/Grok Night
share/ghostty/themes/Gruber Darker
share/ghostty/themes/Gruvbox Dark
share/ghostty/themes/Gruvbox Dark Hard
share/ghostty/themes/Gruvbox Light
share/ghostty/themes/Gruvbox Light Hard
share/ghostty/themes/Gruvbox Material
share/ghostty/themes/Gruvbox Material Dark
share/ghostty/themes/Gruvbox Material Light
share/ghostty/themes/Guezwhoz
share/ghostty/themes/Hacktober
share/ghostty/themes/Hardcore
share/ghostty/themes/Harper
share/ghostty/themes/Harvest Moon
share/ghostty/themes/Haunted House
share/ghostty/themes/Havn Daggry
share/ghostty/themes/Havn Skumring
share/ghostty/themes/HaX0R Blue
share/ghostty/themes/HaX0R Gr33N
share/ghostty/themes/HaX0R R3D
share/ghostty/themes/hazyland
share/ghostty/themes/Heeler
share/ghostty/themes/Hellfire
share/ghostty/themes/High Desert Snow
share/ghostty/themes/High Voltage Highway
share/ghostty/themes/Highway
share/ghostty/themes/Hipster Green
share/ghostty/themes/Hivacruz
share/ghostty/themes/HN After Dark
share/ghostty/themes/HN Classic
share/ghostty/themes/Hocus Pocus
share/ghostty/themes/Homebrew
share/ghostty/themes/Hopscotch
share/ghostty/themes/Hopscotch.256
share/ghostty/themes/Horizon
share/ghostty/themes/Horizon Bright
share/ghostty/themes/Horizons
share/ghostty/themes/Hot Dog Stand
share/ghostty/themes/Hot Dog Stand (Mustard)
share/ghostty/themes/Hurtado
share/ghostty/themes/Hybrid
share/ghostty/themes/Hyper
share/ghostty/themes/Hysterical Frequency
share/ghostty/themes/IBM 5153 CGA
share/ghostty/themes/IBM 5153 CGA (Black)
share/ghostty/themes/Iceberg Dark
share/ghostty/themes/Iceberg Light
share/ghostty/themes/IC Green PPL
share/ghostty/themes/IC Orange PPL
share/ghostty/themes/Icy Glacier
share/ghostty/themes/Idea
share/ghostty/themes/Idle Toes
share/ghostty/themes/iglass Dark
share/ghostty/themes/iglass Light
share/ghostty/themes/IR Black
share/ghostty/themes/IRIX Console
share/ghostty/themes/IRIX Terminal
share/ghostty/themes/Isocon Dark
share/ghostty/themes/Isocon Light
share/ghostty/themes/iTerm2 Dark Background
share/ghostty/themes/iTerm2 Default
share/ghostty/themes/iTerm2 Light Background
share/ghostty/themes/iTerm2 Pastel Dark Background
share/ghostty/themes/iTerm2 Smoooooth
share/ghostty/themes/iTerm2 Solarized Dark
share/ghostty/themes/iTerm2 Solarized Light
share/ghostty/themes/iTerm2 Tango Dark
share/ghostty/themes/iTerm2 Tango Light
share/ghostty/themes/Jackie Brown
share/ghostty/themes/Jack O' Lantern
share/ghostty/themes/Japanesque
share/ghostty/themes/Jellybeans
share/ghostty/themes/JetBrains Darcula
share/ghostty/themes/JetBrains Islands Dark
share/ghostty/themes/JetCalm Light
share/ghostty/themes/Jubi
share/ghostty/themes/Jump Start
share/ghostty/themes/Jute Espresso
share/ghostty/themes/Kanagawabones
share/ghostty/themes/Kanagawa Dragon
share/ghostty/themes/Kanagawa Lotus
share/ghostty/themes/Kanagawa Wave
share/ghostty/themes/Kanso Ink
share/ghostty/themes/Kanso Mist
share/ghostty/themes/Kanso Pearl
share/ghostty/themes/Kanso Zen
share/ghostty/themes/Karasu Night
share/ghostty/themes/Karasu Snow
share/ghostty/themes/Karma Dark
share/ghostty/themes/Karma Dark Dimmed
share/ghostty/themes/Karma Dark HC
share/ghostty/themes/Karma Light
share/ghostty/themes/Karma Light Dimmed
share/ghostty/themes/Karma Light HC
share/ghostty/themes/Kashmir Nights
share/ghostty/themes/Keys Ocean Sunset
share/ghostty/themes/Keys Ocean Sunset HC
share/ghostty/themes/Kibble
share/ghostty/themes/Kitty Default
share/ghostty/themes/Kitty Low Contrast
share/ghostty/themes/Klein Void
share/ghostty/themes/Kolorit
share/ghostty/themes/Konsolas
share/ghostty/themes/Kurokula
share/ghostty/themes/Kwyjibo
share/ghostty/themes/Lab Fox
share/ghostty/themes/Laser
share/ghostty/themes/Last Broadcast
share/ghostty/themes/Later This Evening
share/ghostty/themes/Lavandula
share/ghostty/themes/Lemon Graphite
share/ghostty/themes/Letterpress
share/ghostty/themes/Light 2026
share/ghostty/themes/Light Owl
share/ghostty/themes/Liquid Carbon
share/ghostty/themes/Liquid Carbon Transparent
share/ghostty/themes/Lit Cell
share/ghostty/themes/Lit Cell Light
share/ghostty/themes/London Bonfire Night
share/ghostty/themes/London Columbia Road
share/ghostty/themes/London Embankment Dusk
share/ghostty/themes/London Soho Night
share/ghostty/themes/Lovelace
share/ghostty/themes/Lunar Dust
share/ghostty/themes/Madman's Diary
share/ghostty/themes/Man Page
share/ghostty/themes/Maple Jute
share/ghostty/themes/Mariana
share/ghostty/themes/Matcha Zen
share/ghostty/themes/Material
share/ghostty/themes/Material Dark
share/ghostty/themes/Material Darker
share/ghostty/themes/Material Design Colors
share/ghostty/themes/Material Ocean
share/ghostty/themes/Mathias
share/ghostty/themes/Matrix
share/ghostty/themes/Matte Black
share/ghostty/themes/Medallion
share/ghostty/themes/Melange Dark
share/ghostty/themes/Melange Light
share/ghostty/themes/Mellifluous
share/ghostty/themes/Mellow
share/ghostty/themes/Mesa Blue
share/ghostty/themes/Mesa Twilight
share/ghostty/themes/Mesila One
share/ghostty/themes/Miami Heat
share/ghostty/themes/Miasma
share/ghostty/themes/Midnight Arcade
share/ghostty/themes/Midnight In Mojave
share/ghostty/themes/Midnight Rambler
share/ghostty/themes/Mindcrime
share/ghostty/themes/Mirage
share/ghostty/themes/Misterioso
share/ghostty/themes/Modus Operandi
share/ghostty/themes/Modus Operandi Deuteranopia
share/ghostty/themes/Modus Operandi Tinted
share/ghostty/themes/Modus Operandi Tritanopia
share/ghostty/themes/Modus Vivendi
share/ghostty/themes/Modus Vivendi Deuteranopia
share/ghostty/themes/Modus Vivendi Tinted
share/ghostty/themes/Modus Vivendi Tritanopia
share/ghostty/themes/Molokai
share/ghostty/themes/Molten Core
share/ghostty/themes/Mona Lisa
share/ghostty/themes/Monokai Classic
share/ghostty/themes/Monokai Pro
share/ghostty/themes/Monokai Pro Light
share/ghostty/themes/Monokai Pro Light Sun
share/ghostty/themes/Monokai Pro Machine
share/ghostty/themes/Monokai Pro Octagon
share/ghostty/themes/Monokai Pro Ristretto
share/ghostty/themes/Monokai Pro Spectrum
share/ghostty/themes/Monokai Remastered
share/ghostty/themes/Monokai Soda
share/ghostty/themes/Monokai SublimeText
share/ghostty/themes/Monokai Vivid
share/ghostty/themes/Monospace Dark
share/ghostty/themes/Monospace Light
share/ghostty/themes/Monsoon Mesa
share/ghostty/themes/Monster Mash
share/ghostty/themes/Moonfly
share/ghostty/themes/Moonwalk
share/ghostty/themes/Motel Vacancy
share/ghostty/themes/Moving Signals
share/ghostty/themes/N0Tch2K
share/ghostty/themes/Nachtschicht
share/ghostty/themes/Nebula Drift
share/ghostty/themes/Neobones Dark
share/ghostty/themes/Neobones Light
share/ghostty/themes/Neon
share/ghostty/themes/Neon Analog
share/ghostty/themes/Neon Purple
share/ghostty/themes/Neopolitan
share/ghostty/themes/Neutron
share/ghostty/themes/Nightfall
share/ghostty/themes/Nightfox
share/ghostty/themes/Night Lion V1
share/ghostty/themes/Night Lion V2
share/ghostty/themes/Night Owl
share/ghostty/themes/Night Owlish Light
share/ghostty/themes/Night Pharmacy
share/ghostty/themes/Niji
share/ghostty/themes/No Clown Fiesta
share/ghostty/themes/No Clown Fiesta Light
share/ghostty/themes/Noctis
share/ghostty/themes/Noctis Azureus
share/ghostty/themes/Noctis Bordo
share/ghostty/themes/Noctis Hibernus
share/ghostty/themes/Noctis Lilac
share/ghostty/themes/Noctis Lux
share/ghostty/themes/Noctis Minimus
share/ghostty/themes/Noctis Obscuro
share/ghostty/themes/Noctis Sereno
share/ghostty/themes/Noctis Uva
share/ghostty/themes/Noctis Viola
share/ghostty/themes/Nocturnal Winter
share/ghostty/themes/Nord
share/ghostty/themes/Nordfox
share/ghostty/themes/Nord Light
share/ghostty/themes/Nord Wave
share/ghostty/themes/Northstar
share/ghostty/themes/Novel
share/ghostty/themes/novmbr
share/ghostty/themes/Numbers Station
share/ghostty/themes/Nvim Dark
share/ghostty/themes/Nvim Light
share/ghostty/themes/Obsidian
share/ghostty/themes/Obsurdian
share/ghostty/themes/Ocean
share/ghostty/themes/Oceanic Material
share/ghostty/themes/Oceanic Next
share/ghostty/themes/Ocotillo
share/ghostty/themes/Ollie
share/ghostty/themes/One Dark Two
share/ghostty/themes/One Double Dark
share/ghostty/themes/One Double Light
share/ghostty/themes/One Half Dark
share/ghostty/themes/One Half Light
share/ghostty/themes/Onenord
share/ghostty/themes/Onenord Light
share/ghostty/themes/Opaline
share/ghostty/themes/Operator Mono Dark
share/ghostty/themes/Outrun Electric
share/ghostty/themes/Overnight Slumber
share/ghostty/themes/owl
share/ghostty/themes/Oxblood
share/ghostty/themes/Oxide
share/ghostty/themes/Oxocarbon
share/ghostty/themes/Ozz's Blizzard
share/ghostty/themes/Painted Desert
share/ghostty/themes/Pale Night Hc
share/ghostty/themes/Pandora
share/ghostty/themes/Paper Tiger
share/ghostty/themes/Paraiso Dark
share/ghostty/themes/Paranoid Circuit
share/ghostty/themes/Parchment
share/ghostty/themes/Patina
share/ghostty/themes/Patina Dark
share/ghostty/themes/Patina Dark Soft
share/ghostty/themes/Patina Lichen
share/ghostty/themes/Patina Light
share/ghostty/themes/Patina Moss
share/ghostty/themes/Patina Stellar
share/ghostty/themes/Paul Millr
share/ghostty/themes/Pencil Dark
share/ghostty/themes/Pencil Light
share/ghostty/themes/Peppermint
share/ghostty/themes/Petrified
share/ghostty/themes/Phala Green Dark
share/ghostty/themes/Pharaoh's Voltage
share/ghostty/themes/Piatto Light
share/ghostty/themes/Pierre Dark
share/ghostty/themes/Pierre Light
share/ghostty/themes/Pissed Off Pancakes
share/ghostty/themes/Pnevma
share/ghostty/themes/Poimandres
share/ghostty/themes/Poimandres Darker
share/ghostty/themes/Poimandres Storm
share/ghostty/themes/Poimandres White
share/ghostty/themes/Poison Apple
share/ghostty/themes/Poltergeist
share/ghostty/themes/Popping And Locking
share/ghostty/themes/Porcelain
share/ghostty/themes/Possessed Toaster
share/ghostty/themes/Powershell
share/ghostty/themes/Prickly Pear
share/ghostty/themes/Primary
share/ghostty/themes/Prince of Barkness
share/ghostty/themes/Prince of Darkness
share/ghostty/themes/Prism
share/ghostty/themes/Prismatica
share/ghostty/themes/Pro
share/ghostty/themes/Pro Light
share/ghostty/themes/Pueblo Night
share/ghostty/themes/Pumpkin Patch
share/ghostty/themes/Pumpkin Spice
share/ghostty/themes/Puppet's Master
share/ghostty/themes/Purplepeter
share/ghostty/themes/Purple Portal
share/ghostty/themes/Purple Rain
share/ghostty/themes/Pyrokai
share/ghostty/themes/Pyrokai Light
share/ghostty/themes/RadicalReborn
share/ghostty/themes/Rapture
share/ghostty/themes/Raycast Dark
share/ghostty/themes/Raycast Light
share/ghostty/themes/Rebecca
share/ghostty/themes/Redacted
share/ghostty/themes/Red Alert
share/ghostty/themes/Red Planet
share/ghostty/themes/Red Rock
share/ghostty/themes/Red Sands
share/ghostty/themes/Relaxed
share/ghostty/themes/Retro
share/ghostty/themes/Retro Legends
share/ghostty/themes/Rhoads Concord
share/ghostty/themes/Rhoads Insipired
share/ghostty/themes/Rhoads Legacy
share/ghostty/themes/Rhoads LP
share/ghostty/themes/Rhoads RR Black
share/ghostty/themes/Rhoads Tribute
share/ghostty/themes/Ride the Current
share/ghostty/themes/Rippedcasts
share/ghostty/themes/Rose Pine
share/ghostty/themes/Rose Pine Dawn
share/ghostty/themes/Rose Pine Moon
share/ghostty/themes/Rouge 2
share/ghostty/themes/Royal
share/ghostty/themes/Royal Rhapsody
share/ghostty/themes/Ryuuko
share/ghostty/themes/Safety Glass
share/ghostty/themes/Saguaro
share/ghostty/themes/Sakura
share/ghostty/themes/Salem
share/ghostty/themes/Sandstone Classic
share/ghostty/themes/Sandstone Ink
share/ghostty/themes/Sandstone Warm
share/ghostty/themes/Sauber
share/ghostty/themes/Scabos Sand
share/ghostty/themes/Scarlet Protocol
share/ghostty/themes/Seafoam Pastel
share/ghostty/themes/Seance
share/ghostty/themes/Sea Shells
share/ghostty/themes/Sedona
share/ghostty/themes/SeedFlip Abyss
share/ghostty/themes/SeedFlip Amethyst
share/ghostty/themes/SeedFlip Canopy
share/ghostty/themes/SeedFlip Carbon
share/ghostty/themes/SeedFlip Coral
share/ghostty/themes/SeedFlip Ember
share/ghostty/themes/SeedFlip Glacier
share/ghostty/themes/SeedFlip Inkwell
share/ghostty/themes/SeedFlip Ivory
share/ghostty/themes/SeedFlip Nightfall
share/ghostty/themes/SeedFlip Phosphor
share/ghostty/themes/SeedFlip Pulse
share/ghostty/themes/SeedFlip Ultraviolet
share/ghostty/themes/SeedFlip Voltage
share/ghostty/themes/SeedFlip Wavelength
share/ghostty/themes/Selenized Black
share/ghostty/themes/Selenized Dark
share/ghostty/themes/Selenized Light
share/ghostty/themes/Seoulbones Dark
share/ghostty/themes/Seoulbones Light
share/ghostty/themes/Sequoia Monochrome Dark
share/ghostty/themes/Sequoia Monochrome Light
share/ghostty/themes/Sequoia Moonlight Dark
share/ghostty/themes/Sequoia Moonlight Light
share/ghostty/themes/Sequoia Retro Dark
share/ghostty/themes/Sequoia Retro Light
share/ghostty/themes/Serendipity Midnight
share/ghostty/themes/Serendipity Morning
share/ghostty/themes/Serendipity Sunset
share/ghostty/themes/Seti
share/ghostty/themes/Shades Of Purple
share/ghostty/themes/Shaman
share/ghostty/themes/Shokunin
share/ghostty/themes/Sierra Gold
share/ghostty/themes/Signal Ghost
share/ghostty/themes/Silent Empire
share/ghostty/themes/SilkCircuit Dawn
share/ghostty/themes/SilkCircuit Glow
share/ghostty/themes/SilkCircuit Neon
share/ghostty/themes/SilkCircuit Soft
share/ghostty/themes/SilkCircuit Vibrant
share/ghostty/themes/Slate
share/ghostty/themes/Sleepy Hollow
share/ghostty/themes/SLOMP
share/ghostty/themes/Smoke on the Terminal
share/ghostty/themes/Smyck
share/ghostty/themes/Snazzy
share/ghostty/themes/Snazzy Soft
share/ghostty/themes/Soft Server
share/ghostty/themes/Solar Flare
share/ghostty/themes/Solarized Darcula
share/ghostty/themes/Solarized Dark Higher Contrast
share/ghostty/themes/Solarized Dark Patched
share/ghostty/themes/Solarized Osaka Night
share/ghostty/themes/Sonokai
share/ghostty/themes/Sonoran Dusk
share/ghostty/themes/Spacedust
share/ghostty/themes/Spacegray
share/ghostty/themes/Spacegray Bright
share/ghostty/themes/Spacegray Eighties
share/ghostty/themes/Spacegray Eighties Dull
share/ghostty/themes/Spiderman
share/ghostty/themes/Spring
share/ghostty/themes/Springfield Resident
share/ghostty/themes/Springfield Resident Hight Contrast
share/ghostty/themes/Square
share/ghostty/themes/Squintless
share/ghostty/themes/Squirrelsong Dark
share/ghostty/themes/Srcery
share/ghostty/themes/Stairway Skies
share/ghostty/themes/Stardust Voltage
share/ghostty/themes/Starlight
share/ghostty/themes/Static Memory
share/ghostty/themes/Sublette
share/ghostty/themes/Subliminal
share/ghostty/themes/Sugarplum
share/ghostty/themes/Sumi Linen
share/ghostty/themes/Sumi Phosphor
share/ghostty/themes/Sun Bleached
share/ghostty/themes/Sundried
share/ghostty/themes/Sunset Copper Relay
share/ghostty/themes/Sunset Drive
share/ghostty/themes/Sunset Strip
share/ghostty/themes/Sweet Emotion
share/ghostty/themes/Symfonic
share/ghostty/themes/Syncopation
share/ghostty/themes/Synthwave
share/ghostty/themes/Synthwave Alpha
share/ghostty/themes/Synthwave Everything
share/ghostty/themes/Tailwind Dark
share/ghostty/themes/Tailwind Light
share/ghostty/themes/Tango Adapted
share/ghostty/themes/Tango Half Adapted
share/ghostty/themes/Tearout
share/ghostty/themes/Teerb
share/ghostty/themes/Terafox
share/ghostty/themes/Terminal Basic
share/ghostty/themes/Terminal Basic Dark
share/ghostty/themes/Terminal Green 1999
share/ghostty/themes/Thayer Bright
share/ghostty/themes/The Fog
share/ghostty/themes/The Hulk
share/ghostty/themes/Thermal Receipt
share/ghostty/themes/Thirteen
share/ghostty/themes/Tinacious Design Dark
share/ghostty/themes/Tinacious Design Light
share/ghostty/themes/Token Dark
share/ghostty/themes/Token Light
share/ghostty/themes/TokyoNight
share/ghostty/themes/TokyoNight Day
share/ghostty/themes/TokyoNight Moon
share/ghostty/themes/TokyoNight Night
share/ghostty/themes/TokyoNight Storm
share/ghostty/themes/Tomorrow
share/ghostty/themes/Tomorrow Night
share/ghostty/themes/Tomorrow Night Blue
share/ghostty/themes/Tomorrow Night Bright
share/ghostty/themes/Tomorrow Night Burns
share/ghostty/themes/Tomorrow Night Eighties
share/ghostty/themes/Toy Chest
share/ghostty/themes/traffic
share/ghostty/themes/Trapped in Amber
share/ghostty/themes/Treehouse
share/ghostty/themes/Trick or Treat
share/ghostty/themes/Tumbling Stones
share/ghostty/themes/Turquoise Trail
share/ghostty/themes/Twilight
share/ghostty/themes/Ubuntu
share/ghostty/themes/Ultra Dark
share/ghostty/themes/Ultra Violent
share/ghostty/themes/Unalive 'Em All
share/ghostty/themes/Undead
share/ghostty/themes/Under The Sea
share/ghostty/themes/Unikitty
share/ghostty/themes/urban
share/ghostty/themes/Urple
share/ghostty/themes/Vacuum Tube
share/ghostty/themes/Vague
share/ghostty/themes/Vaporwave Sunset
share/ghostty/themes/Vaughn
share/ghostty/themes/Velvet Court
share/ghostty/themes/Vercel
share/ghostty/themes/Verdigris
share/ghostty/themes/Vesper
share/ghostty/themes/Vibrant Ink
share/ghostty/themes/Vimbones
share/ghostty/themes/Violet Dark
share/ghostty/themes/Violet Light
share/ghostty/themes/Violite
share/ghostty/themes/Warm Burnout Dark
share/ghostty/themes/Warm Burnout Light
share/ghostty/themes/Warm Neon
share/ghostty/themes/Wez
share/ghostty/themes/Whimsy
share/ghostty/themes/White Sands
share/ghostty/themes/Wild Cherry
share/ghostty/themes/Willow Grove
share/ghostty/themes/Wilmersdorf
share/ghostty/themes/Witches' Brew
share/ghostty/themes/Witching Hour
share/ghostty/themes/Wombat
share/ghostty/themes/Wryan
share/ghostty/themes/X
share/ghostty/themes/X Berlin
share/ghostty/themes/X Bogota
share/ghostty/themes/Xcode Dark
share/ghostty/themes/Xcode Dark hc
share/ghostty/themes/Xcode Light
share/ghostty/themes/Xcode Light hc
share/ghostty/themes/Xcode WWDC
share/ghostty/themes/X Helsinki
share/ghostty/themes/X Lahabana
share/ghostty/themes/X London
share/ghostty/themes/X Madrid
share/ghostty/themes/X Miami
share/ghostty/themes/X Oslo
share/ghostty/themes/X Paris
share/ghostty/themes/X Praha
share/ghostty/themes/X Tokio
share/ghostty/themes/Y2K Chrome
share/ghostty/themes/Yngwie's Strat
share/ghostty/themes/Zacess Cream
share/ghostty/themes/Zacess Dark
share/ghostty/themes/Zacess Light
share/ghostty/themes/Zacess Yellow on Black
share/ghostty/themes/Zenbones
share/ghostty/themes/Zenbones Dark
share/ghostty/themes/Zenbones Light
share/ghostty/themes/Zenburn
share/ghostty/themes/Zenburned
share/ghostty/themes/Zenwritten Dark
share/ghostty/themes/Zenwritten Light
share/icons/hicolor/1024x1024/apps/com.mitchellh.ghostty.png
share/icons/hicolor/128x128@2/apps/com.mitchellh.ghostty.png
share/icons/hicolor/128x128/apps/com.mitchellh.ghostty.png
share/icons/hicolor/16x16@2/apps/com.mitchellh.ghostty.png
share/icons/hicolor/16x16/apps/com.mitchellh.ghostty.png
share/icons/hicolor/256x256@2/apps/com.mitchellh.ghostty.png
share/icons/hicolor/256x256/apps/com.mitchellh.ghostty.png
share/icons/hicolor/32x32@2/apps/com.mitchellh.ghostty.png
share/icons/hicolor/32x32/apps/com.mitchellh.ghostty.png
share/icons/hicolor/512x512/apps/com.mitchellh.ghostty.png
share/kio/servicemenus/com.mitchellh.ghostty.desktop
share/locale/be/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/bg/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/ca/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/da/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/de/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/es_AR/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/es_BO/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/es_ES/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/eu/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/fr/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/ga/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/he/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/hr/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/hu/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/id/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/it/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/ja/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/kk/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/ko_KR/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/lt/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/lv/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/mk/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/nb/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/nl/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/pl/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/pt_BR/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/ru/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/sr@latin/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/sr/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/tr/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/uk/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/vi/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/zh_CN/LC_MESSAGES/com.mitchellh.ghostty.mo
share/locale/zh_TW/LC_MESSAGES/com.mitchellh.ghostty.mo
share/metainfo/com.mitchellh.ghostty.metainfo.xml
share/nautilus-python/extensions/ghostty.py
share/nvim/site/compiler/ghostty.vim
share/nvim/site/ftdetect/ghostty.vim
share/nvim/site/ftplugin/ghostty.vim
share/nvim/site/syntax/ghostty.vim
share/pkgconfig/libghostty-vt.pc
share/pkgconfig/libghostty-vt-static.pc
share/systemd/user/app-com.mitchellh.ghostty.service
share/terminfo/g/ghostty
share/terminfo/x/xterm-ghostty
share/vim/vimfiles/compiler/ghostty.vim
share/vim/vimfiles/ftdetect/ghostty.vim
share/vim/vimfiles/ftplugin/ghostty.vim
share/vim/vimfiles/syntax/ghostty.vim
share/zsh/site-functions/_ghostty
LIST
# Remove now-empty directories the install created.
for d in include/ghostty share/ghostty share/nautilus-python share/kio share/bat share/metainfo; do
  [ -d "$P/$d" ] && find "$P/$d" -depth -type d -empty -delete 2>/dev/null || true
done
rm -f "$P/share/dbus-1/services/com.mitchellh.ghostty.service" \
      "$P/share/applications/com.mitchellh.ghostty.desktop" \
      "$P/share/systemd/user/app-com.mitchellh.ghostty.service"
update-desktop-database "$P/share/applications" 2>/dev/null || true
systemctl --user daemon-reload 2>/dev/null || true
echo "removed local Ghostty install; /usr/bin/ghostty is active again"
echo "(running windows keep the old binary until you close them)"
