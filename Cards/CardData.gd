class_name CardData 
extends Resource

enum Suit { SPADES, CLUBS, DIAMONDS, HEARTS}
enum Rank { SIX, SEVEN, EIGHT, NINE, TEN, JACK, QUEEN, KING, ACE}

@export var suit: Suit
@export var rank: Rank


func toString() -> String:
	return "%s of %s" % [Rank.keys()[rank], Suit.keys()[suit]]
