package main

import rl "vendor:raylib"
import "vendor:raylib/rlgl"

EntityType :: enum {
	BALL,
	WALL,
	REMOVED,
}

Entity :: struct {
	pos:  rl.Vector3,
	type: EntityType,
}

WINDOW_WIDTH :: 500
WINDOW_HEIGHT :: 650
MAX_ENTITIES :: 1000
LAST_ENTITY_ID := 1

add_entity :: proc(entities: ^[MAX_ENTITIES]Entity, entity: Entity) {
	for &e in entities {
		if e.type == .REMOVED {
			e = entity
			return
		}
	}
	if (LAST_ENTITY_ID >= MAX_ENTITIES) {
		return
	}
	entities[LAST_ENTITY_ID] = entity
	LAST_ENTITY_ID += 1
}

main :: proc() {
	rl.SetConfigFlags({.MSAA_4X_HINT})
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "test")
	rl.SetTargetFPS(60)

	camera: rl.Camera3D
	camera.position = {10, 10, 10}
	camera.up = {0, 1, 0}
	camera.fovy = 90
	camera.projection = .PERSPECTIVE
	cube_position: rl.Vector3


	for (!rl.WindowShouldClose()) {
		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)

		rl.BeginMode3D(camera)

		rl.DrawSphere(cube_position, 2.0, rl.RED)
		rl.DrawGrid(10, 5.0)
		rlgl.PushMatrix()
		rlgl.Rotatef(90, 1, 0, 0)
		rl.DrawGrid(10, 5.0)
		rlgl.PopMatrix()

		rlgl.PushMatrix()
		rlgl.Rotatef(90, 0, 0, 1)
		rl.DrawGrid(10, 5.0)
		rlgl.PopMatrix()

		rl.EndMode3D()

		rl.EndDrawing()
	}

	rl.CloseWindow()

}
