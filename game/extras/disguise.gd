class_name Disguise
extends RefCounted
## Outfits that fool people. (Rules further down.)

const LOOKS := {}
## What each one looks like, over Cast.NORB. An empty string takes something off.
const WEAR := {
	"hv": {"coat": "", "print": "", "top": "4a6a8a", "legs": "3a4458", "shorts": false, "sandals": "", "socks": "", "shoes": "8a5a30", "vest": "f07a28", "strips": "f0f0d8", "hat": "hardhat", "hat_c": "f4f0e4", "holds": "clipboard"},
	"st": {"coat": "", "print": "", "top": "f0ece0", "legs": "3a3a44", "shorts": false, "bib": "3a7a4a", "hat": "papercap"},
	"dl": {"coat": "", "print": "", "top": "a07040", "legs": "a07040", "hat": "cap", "hat_c": "7a4e28", "sandals": "", "shoes": "2a2220", "holds": "parcel", "badge": true},
	"tr": {"coat": "", "print": "", "top": "e0584a", "pat": 4, "legs": "d8c8a0", "camera": true, "hat": "bucket", "hat_c": "f0e8d0"},
	"gu": {"coat": "", "print": "", "top": "4a6498", "legs": "2c3450", "shorts": false, "sandals": "", "socks": "", "shoes": "1a1a1e", "tie": "14161e", "badge": true, "hat": "cap", "hat_c": "2c3c68", "holds": "flashlight"},
	"sc": {"coat": "f4f4f0", "print": "", "top": "4aa8a0", "legs": "4aa8a0", "shorts": false, "steth": true, "hat": ""},
	"bw": {"coat": "", "print": "", "top": "f4f0e0", "legs": "f4f0e0", "shorts": false, "sandals": "", "socks": "", "shoes": "e8e0c8", "gloves": "d8b060", "hat": "veil"},
	"tx": {"coat": "1a1a22", "print": "", "top": "f8f6f0", "legs": "1a1a22", "shorts": false, "sandals": "", "socks": "", "shoes": "101014", "bow": "14141a", "hat": "tophat"},
}


static func dressed(l: Dictionary, id: String) -> Dictionary:
	var w: Dictionary = WEAR[id]
	for k: String in w:
		if w[k] is String and w[k] == "" and k != "hat": l.erase(k)
		else: l[k] = w[k]
	l.outfit = id
	return l
