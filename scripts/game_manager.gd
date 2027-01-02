extends Node

#region Yarns
enum yarns {
	red,		#0
	blue,		#1
	green,		#2
	yellow,		#3
	pink,		#4
	white,		#5
	black,		#6
	purple,		#7
	zebra,		#8, I FORGOT TO ADD THIS ONE
	lead,		#9
	rainbow,	#10
	ceramic_0,	#11
	ceramic_1,	#12
	ceramic_2,	#13
	ceramic_3,	#14
	ceramic_4,	#15
	moab,		#16
	bfb,		#17
	zomg,		#18
	ddt,		#19
	bad			#20
}

var yarnDict: Dictionary[GameManager.yarns, Yarn]

var yarnSenderDict: Dictionary[int, YarnSender]
	## Dictionary{Round, YarnSender}

#endregion

#region Rounds
var roundNr: int = 0
#endregion

#region Maps

enum maps {
	Glade,
	GodotFactory
}

var ml: MapLoader
var selectedMap: maps
var isOnLeftSide: bool

#endregion

#region UI Elements
var hpBars: Array[HpBar]
#endregion
