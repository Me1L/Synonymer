class_name Enums

enum Rarity {
	COMMON,
	UNCOMMON,
	RARE,
	LEGENDARY
}


enum ArtType {
	ATTACK,
	UTILITY,
	DEFENSE,
	HEAL,
	MUTATION
}

enum Affinity {
	NONE,
	PHYSICAL,

}

enum Class {
	MAGE,
	WARRIOR
}


const RARITY_COLORS = {
	Rarity.COMMON: Color.CORNFLOWER_BLUE,
	Rarity.UNCOMMON: Color.FOREST_GREEN,
	Rarity.RARE: Color.RED,
	Rarity.LEGENDARY: Color.WEB_PURPLE,
}
