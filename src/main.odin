package main

import rl "vendor:raylib"

main :: proc() {
	rl.InitWindow(900, 600, "test")

	for (!rl.WindowShouldClose()) {
		rl.BeginDrawing()
		rl.ClearBackground(rl.RED)
		rl.EndDrawing()
	}
	rl.CloseWindow()
}
