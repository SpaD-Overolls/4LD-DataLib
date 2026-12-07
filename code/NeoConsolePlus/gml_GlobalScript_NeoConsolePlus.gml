/// FUNCTIONS

function string_extract_real(str)
{
	try 
	{
		return real(str);
	}
	catch (_exception)
	{
		return "nan";
	}
}

function string_extract_int(str)
{
	try 
	{
		return round(real(str));
	}
	catch (_exception)
	{
		return "nan";
	}
}

function string_is_numeric(str)
{
	return (is_numeric(string_extract_real(str)));
}