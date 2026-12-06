/// PATCH

function generate_face_tiles()
/// REPLACE
for (var i = 0; i < UnknownEnum.Value_201; i++)
/// CODE
if (!instance_exists(DataLib) || !DataLib.Ready)
	exit;

for (var i = 0; i < array_length(DataLib.ID); i++)
/// END