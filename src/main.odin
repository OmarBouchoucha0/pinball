package main

import "core:dynlib"
import "core:fmt"
import "core:os"
import "core:time"
import rl "vendor:raylib"

LIB_PATH :: "./out/game." + dynlib.LIBRARY_FILE_EXTENSION

WINDOW_WIDTH :: 500
WINDOW_HEIGHT :: 650

Game_API :: struct {
	init:     proc() -> rawptr,
	update:   proc(memory: rawptr),
	__handle: dynlib.Library,
}

load_game :: proc(version: int) -> (api: Game_API, ok: bool) {
	path := fmt.tprintf("./out/game_%d.%s", version, dynlib.LIBRARY_FILE_EXTENSION)
	if os.copy_file(path, LIB_PATH) != nil do return

	_, ok = dynlib.initialize_symbols(&api, path, "game_")
	ok = ok && api.init != nil && api.update != nil
	return
}

main :: proc() {
	rl.SetConfigFlags({.MSAA_4X_HINT})
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "test")
	defer rl.CloseWindow()
	rl.SetTargetFPS(60)

	version := 0
	last_write, _ := os.last_write_time_by_name(LIB_PATH)
	game, ok := load_game(version)
	if !ok {
		fmt.eprintln("Could not load the game library. Build it first.")
		return
	}
	memory := game.init()

	for !rl.WindowShouldClose() {
		t, err := os.last_write_time_by_name(LIB_PATH)
		if err == nil && t != last_write {
			new_game, loaded := load_game(version + 1)
			if loaded {
				game = new_game
				last_write = t
				version += 1
				fmt.println("Reloaded", version)
			}
		}

		game.update(memory)
		free_all(context.temp_allocator)
	}
}
