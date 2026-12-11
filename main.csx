#load "scripts/ump.csx"

using UndertaleModLib.Models;

class DataLibLoader : UMPLoader
{
	public override string CodePath => "code/";

    public override bool UseGlobalScripts => true;
	
	public override string[] GetCodeNames(string filePath)
    {
        List<string> entries = new List<string>();
        string fileName = Path.GetFileNameWithoutExtension(filePath);
		
		// assume all code files starting with o are for objects
		if (fileName.StartsWith("o"))
		{
			fileName = "gml_Object_" + fileName;
		}
		
        entries.Add(fileName);
        return entries.ToArray();
    }
	
	public DataLibLoader(UMPWrapper wrapper) : base(wrapper)
    {
    }
	
	public override bool AcceptFile(string filePath)
    {
        return true;
    }

}

void Build()
{
	DataLibLoader loader = new(UMP_WRAPPER);
	
	string scriptPath = Path.GetDirectoryName(ScriptPath);
	loader.Load();
	
	AssignParent("DataLib", "oSingletonParent");
	RunUMTScript(Path.Combine(scriptPath, "scripts", "FindAndReplace.csx"));
	
	ScriptMessage("DataLib for Five Nights at Frickbear's 3 + Four Layers Down was imported!");
}

void AssignParent(string ChildName, string ParentName)
{
	UndertaleGameObject childObj = Data.GameObjects.ByName(ChildName);
	UndertaleGameObject parentObj = Data.GameObjects.ByName(ParentName);
	if (childObj != null && parentObj != null)
	{
		childObj.ParentId = parentObj;
	}
}