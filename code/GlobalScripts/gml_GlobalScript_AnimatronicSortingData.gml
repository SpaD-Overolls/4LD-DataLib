/// PATCH


/// AFTER
function get_animatronic_role(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
{
	var char = DataLib.ID[arg0];
	if (struct_exists(char, "Role"))
	{
		if (is_array(char.Role))
			return char.Role;
		else
			return [char.Role];
	}
	else
	{
		var groups = char.Groups;
		for (var i = 0; i < array_length(groups); i++)
		{
			switch(char.Type)
			{
				case "Animatronic":
					return ["Enemy", "Animatronic"];
				
				case "Jumpscarer":
					return ["Enemy", "Jumpscarer"];
				
				case "Boss":
					return ["Enemy", "Boss"];
				
				case "Shop":
					return ["NPC", "Shopkeeper"];
				
				case "Guard":
					return ["Guard"];
			}
		}
		
		return ["NPC", "Story Character"];
	}
}
/// END


/// AFTER
function get_animatronic_colors(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].Colors;
/// END


/// AFTER
function get_animatronic_gender(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].Gender;
/// END


/// REPLACE
function get_animatronic_debut(arg0)
{
/// CODE
function get_animatronic_debut(arg0, exact = false)
{
	if (instance_exists(DataLib) && DataLib.Ready)
	{
		var data = global.data(arg0);
		var ret = {Name: "", Year: infinity}
		if (is_struct(data))
		{
			var data_debut = struct_get_with_fallback(data, "Debut", {Name: "", Year: infinity})
			ret.Name = data.Debut.Name;
			ret.Year = exact ? data.Debut.Year : floor(data.Debut.Year)
		}
		
		return ret;
	}
/// END


/// AFTER
function get_animatronic_va(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].VA;
/// END


/// AFTER
function get_animatronic_set(arg0)
{
/// CODE
if (instance_exists(DataLib) && DataLib.Ready)
	return DataLib.ID[arg0].AnimatronicSet;
/// END


/// PREPEND
function get_date_from_debut_name(name)
{
	switch (name)
	{
		case "The Desolate Room": return 2007;
		case "DOOFAS": return 1994;
		case "There Is No Pause Button!!": return 2013; // this SHOULD be around 2014.0318 but vanilla has it wrong according to the sources i can find
		case "Chipper & Sons Lumber Co.": return 2013.1215;
		case "Five Nights at Freddy's": return 2014.0808;
		case "Five Nights at Freddy's 2": return 2014.1110;
		case "Five Nights at Freddy's 3": return 2015.0302;
		case "Five Nights at Freddy's 4": return 2015.0723;
		case "Five Nights at Freddy's 4 - Halloween Edition": return 2015.1031;
		case "Five Nights at Candy's": return 2015.0718;
		case "Five Nights at Freddy's: The Silver Eyes": 2015.1217;
		case "FNAF World: Halloween Edition": return 2015.1028;
		case "The Joy of Creation: Classic": return 2015.1130;
		case "FNAF World": return 2016.0121;
		case "FNAF World - Update 2": return 2016.0516;
		case "Five Nights at Freddy's: Sister Location": return 2016.1007;
		case "Five Nights at Freddy's: Sister Location - Custom Night": return 2016.1201;
		case "Popgoes": return 2016.0626; // technically popgoes arcade came out first but whatever
		case "Freddy Fazbear's Pizzeria Simulator": return 2017.1204;
		case "Five Nights at Freddy's: The Twisted Ones": return 2017.0627;
		case "Five Nights at Freddy's: Help Wanted": return 2019.0528;
		case "Five Nights at Freddy's: Help Wanted - Curse of Dreadbear": return 2019.1023;
		case "Freddy in Space 2": return 2019.1203;
		case "Five Nights at Freddy's AR: Special Delivery": return 2019.1125;
		case "Five Nights at Frickbear's": return 2019; // 2020.0218 HOW DO YOU GET THIS ONE WRONG
		case "The Walten Files - Company Introductory Tape": return 2020.0426;
		case "Five Nights at Freddy's: Security Breach": return 2021.1216;
		case "Five Nights at Freddy's: Security Breach - RUIN": return 2023.0725;
		case "Five Nights at Freddy's Interactive Novel #3: Escape the Pizzaplex": return 2025.0401;
		case "Five Nights at Freddy's: Tales from the Pizzaplex #1: Lally's Game": return 2022.0719;
		case "POPGOES Arcade: POPGOES and The Machinist" return 2022.0701;
		case "Five Nights at Frickbear's 2": return 2022.0222;
		case "Five Nights at Freddy's (Film)": return 2023.1026;
		case "Five Nights at Freddy's: Help Wanted 2": return 2023.1214;
		case "Five Nights at Freddy's: Secret of the Mimic": return 2025.0613;
		case "Five Nights at Frickbear's 3": return 2026.0313;
		case "Five Nights at Freddy's Interactive Novel #0: VIP": return 2024.0803;
		case "Five Nights at Freddy's: Tales from the Pizzaplex 4: Submechanophobia": return 2022.1227;
		case "Playtime With Percy": return 2023.0804;
		case "Freddy or Not": return infinity;
	}
	if (string_starts_with(name, "Fazbear Frights #1:"))
		return 2019.1226;
	if (string_starts_with(name, "Fazbear Frights #8"))
		return 2021.0504;
	if (string_starts_with(name, "Fazbear Frights #12"))
		return 2022.0419;

	return undefined;
}
/// END