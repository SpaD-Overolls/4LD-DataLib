/// PATCH

/// REPLACE
RoomDestination = title_screen();
/// CODE
{
	RoomDestination = title_screen();
	// rollback data to avoid receiving credit for
	// stats that the player didnt commit to (salvages, etc)
	// all the stats that have to be saved should all save function after themselves
	load_permanent_data();
}