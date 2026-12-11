/// IMPORT
Ready = true;
reset_ai_levels();
self.reset_descriptions();
load_permanent_data_modded();
load_run_data();
create_mod_singletons();
generate_face_tiles();

do
    array_push(global.Skins, -1);
until (array_length(global.Skins) >= array_length(ID));

global.SkinsFunctional = array_create(array_length(DataLib.ID), -1);