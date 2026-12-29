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
	camera.position = {0, 10, 10}
	camera.up = {0, 1, 0}
	camera.fovy = 90
	camera.projection = .PERSPECTIVE
	s.camera = camera
	return s
}

@(export)
game_update :: proc(memory: rawptr) {
	s := (^State)(memory)

	sphere_position: rl.Vector3

	r_lever_position: rl.Vector3 = {2.5, 0, 8}
	r_lever_size: rl.Vector3 = {4, 0.5, 0.5}

	f_lever_position: rl.Vector3 = {-2.5, 0, 8}
	f_lever_size: rl.Vector3 = {4, 0.5, 0.5}

	rl.BeginDrawing()
	rl.ClearBackground(rl.BLACK)

	rl.BeginMode3D(s.camera)

	rl.DrawSphere(sphere_position, 1.0, rl.RED)

	rlgl.PushMatrix()
	rlgl.Translatef(r_lever_position.x, r_lever_position.y, r_lever_position.z)
	rlgl.Rotatef(30, 0, 1, 0)
	rl.DrawCubeV({0, 0, 0}, r_lever_size, rl.WHITE)
	rlgl.PopMatrix()

	rlgl.PushMatrix()
	rlgl.Translatef(f_lever_position.x, f_lever_position.y, f_lever_position.z)
	rlgl.Rotatef(-30, 0, 1, 0)
	rl.DrawCubeV({0, 0, 0}, f_lever_size, rl.WHITE)
	rlgl.PopMatrix()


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
