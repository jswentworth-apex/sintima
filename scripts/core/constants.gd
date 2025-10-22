extends Node
## Game constants - autoload singleton

# Screen dimensions
const SCREEN_WIDTH = 1280
const SCREEN_HEIGHT = 720

# Combat constants
const UNIT_SIZE = 30
const GRID_SIZE = 30

# Experience per level
const XP_PER_LEVEL = 100

# Movement and action points
const BASE_MOVEMENT_POINTS = 6
const BASE_ACTION_POINTS = 2

# Combat ranges
const MELEE_RANGE = 1
const DEFAULT_SKILL_RANGE = 5

# Rank names
const RANK_NAMES = [
	"Mortal",
	"Exemplar", 
	"Champion",
	"Hero",
	"Paragon",
	"Legend",
	"Myth",
	"Demigod",
	"God"
]

# Attribute costs by rank
const ATTRIBUTE_COSTS = {
	0: 1,  # Mortal
	1: 2,  # Exemplar
	2: 4,  # Champion
	3: 8,  # Hero
	4: 16, # Paragon
	5: 32, # Legend
	6: 64, # Myth
	7: 128, # Demigod
	8: 256  # God
}
