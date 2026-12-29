package game

import rl "vendor:raylib"
import "vendor:raylib/rlgl"

MAX_ENTITIES :: 1000

EntityType :: enum {
	BALL,
	WALL,
	REMOVED,
}

Entity :: struct {
	pos:  rl.Vector3,
	type: EntityType,
}

State :: struct {
	entites:        [MAX_ENTITIES]Entity,
	last_entity_id: int,
	camera:         rl.Camera3D,
}


@(export)
game_init :: proc() -> rawptr {
	s := new(State)
	s.last_entity_id = 1

	camera: rl.Camera3D
	camera.position = {10, 10, 10}
	camera.up = {0, 1, 0}
	camera.fovy = 90
	camera.projection = .PERSPECTIVE
	s.camera = camera
	return s
}

@(export)
game_update :: proc(memory: rawptr) {
	s := (^State)(memory)

	cube_position: rl.Vector3

	rl.BeginDrawing()
	rl.ClearBackground(rl.BLACK)

	rl.BeginMode3D(s.camera)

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


add_entity :: proc(entities: ^[MAX_ENTITIES]Entity, entity: Entity, last_entity_id: ^int) {
	for &e in entities {
		if e.type == .REMOVED {
			e = entity
			return
		}
	}
	if (last_entity_id^ >= MAX_ENTITIES) {
		return
	}
	entities[last_entity_id^] = entity
	last_entity_id^ += 1
}
