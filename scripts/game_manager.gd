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
	zebra,		#7, I FORGOT THIS ONE
	purple,		#8
	lead,		#9
	rainbow,	#10
	ceramic,	#11
	moab,		#12
	bfb,		#13
	zomg,		#14
	ddt,		#15
	bad			#16
}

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
