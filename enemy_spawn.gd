extends Timer

func spawnrate_anpassen():
	$".".wait_time = max(0.25, 0.75- (Global.schwierigkeitstufe - 1) * 0.05)
