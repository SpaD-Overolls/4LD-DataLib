#load "ump.csx"
#load "loader.csx"
#load "utils_g3m.csx"

using G3MLib.DataFile.Models;
using System.IO;
using System.Text.Json;
using System.Collections.Generic;
using System.Text.RegularExpressions;

void Build()
{
    string scriptPath = Path.Combine(Path.GetDirectoryName(ScriptPath));
	DataLibMod mod = new();
    
	mod.key = "";
	bool usesDL = false;
	
	// the ACTUAL building process
	try
	{
        // UMP load
        DataLibLoader loader = new(UMP_WRAPPER, mod);
        loader.Load();
        
        // automatic reparenting
        AutomaticParenting(loader, usesDL);
        
        AssignParent("DataLib", "oSingletonParent");
        RunUMTScript(Path.Combine(scriptPath, "scripts", "FindAndReplace.csx"));
	}
	finally
	{
	}
}