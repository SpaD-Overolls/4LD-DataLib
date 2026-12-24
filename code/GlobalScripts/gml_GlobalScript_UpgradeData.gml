/// PATCH

/// AFTER
function get_upgrades(arg0 = -1)
{
/// CODE
    if (instance_exists(DataLib) && DataLib.Ready)
    {
        if (!is_numeric(arg0) || arg0 >= 0)
	        return global.data(arg0, "Upgrade")
        else
        {
            var ret = []
            array_copy(ret, 0, DataLib.UG, 0, infinity)
            return ret;
        }
    }
/// END