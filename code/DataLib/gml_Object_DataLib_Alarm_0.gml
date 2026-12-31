/// IMPORT
Species = get_species_lists();
Ready = true;
reset_ai_levels();
self.reset_descriptions();
load_permanent_data_modded();
load_run_data();
create_mod_singletons();

do
    array_push(global.Skins, -1);
until (array_length(global.Skins) >= array_length(ID));

global.SkinsFunctional = array_create(array_length(DataLib.ID), -1);

emit_signal("AfterInitialization");

define_music_loops();
generate_face_tiles();
generate_voicelines();