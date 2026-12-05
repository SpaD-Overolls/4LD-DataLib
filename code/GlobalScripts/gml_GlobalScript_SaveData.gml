/// PATCH

/// AFTER
function save_permanent_data()
{
/// CODE
with (DataLib)
	save_permanent_data_modded();
/// END


/// AFTER
function load_permanent_data()
{
/// CODE
with (DataLib)
	load_permanent_data_modded();
/// END



/// PREPEND
global.DataLibRunData = {};
/// END



/// AFTER
function initialize_save_data()
{
/// CODE
with (DataLib)
	flush_run_data();
/// END

/// AFTER
function initialize_endless_data()
{
/// CODE
with (DataLib)
	flush_run_data();
/// END



/// AFTER
_EndlessInventory: global.EndlessInventory,
/// CODE
_DataLibRunData: (instance_exists(DataLib) && DataLib.Ready) ? DataLib.save_run_data() : global.DataLibRunData,
/// END

/// BEFORE
_ShuffleMode: global.ShuffleMode,
/// CODE
_DataLibRunData: (instance_exists(DataLib) && DataLib.Ready) ? DataLib.save_run_data() : global.DataLibRunData,
/// END



/// AFTER
global.EndlessInventory = _LoadData._EndlessInventory;
/// CODE
global.DataLibRunData = struct_get(_LoadData, "_DataLibRunData", {});
with(DataLib)
	load_run_data();
/// END

/// BEFORE
global.ShuffleMode = _LoadData._ShuffleMode;
/// CODE
global.DataLibRunData = struct_get(_LoadData, "_DataLibRunData", {});
with(DataLib)
	load_run_data();
/// END