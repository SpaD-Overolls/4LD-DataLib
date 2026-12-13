/// IMPORT

if (!is_paused())
{
	if (array_length(ConsoleCommandQueue) > 0)
	{
		for (var i = 0; i < array_length(ConsoleCommandQueue); i++)
		{
			if (is_array(ConsoleCommandQueue[i]))
				method_call(ConsoleCommandQueue[i][0], ConsoleCommandQueue[i][1]);
			else
				value_or_method(ConsoleCommandQueue[i]);
		}
		
		ConsoleCommandQueue = [];
	}
}