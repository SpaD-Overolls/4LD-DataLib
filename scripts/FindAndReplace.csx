using System.Text;
using System;
using System.IO;
using System.Threading;
using System.Threading.Tasks;
using System.Text.RegularExpressions;
using System.Linq;

EnsureDataLoaded();

// If we ever need this for more than one thing, it would be better to pass args through environment

bool caseSensitive = false;
bool multiline = false;
bool isRegex = false;
String keyword = "for (var i = 0; i <= 90; i++)";
String replacement = "for (var i = 0; i < array_length(DataLib.ID); i++)";

string[] targetNames = new string[] 
{ 
	"gml_GlobalScript_generate_custom_guards", 
};

HashSet<string> targetSet = new HashSet<string>(targetNames, StringComparer.OrdinalIgnoreCase);

List<UndertaleCode> toDump = Data.Code
	.Where(c => c.ParentEntry is null && c.Name != null && targetSet.Contains(c.Name.Content))
	.ToList(); 

UndertaleModLib.Compiler.CodeImportGroup importGroup = new(Data, null, Data.ToolInfo.DecompilerSettings)
{
	MainThreadAction = MainThreadAction
};
foreach (UndertaleCode code in toDump)
{
	if (code is not null)
	{
		importGroup.QueueFindReplace(code, keyword, replacement, caseSensitive);
	}
}
importGroup.Import();

