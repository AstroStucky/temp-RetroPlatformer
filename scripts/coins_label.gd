extends Label


var coins := 0

func add_coin(amount):
	coins += amount
	text = "Coins: " + str(coins)
