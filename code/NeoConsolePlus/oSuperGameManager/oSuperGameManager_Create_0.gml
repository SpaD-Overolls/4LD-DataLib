/// PATCH

/// PREPEND
global.ConsoleOutput = [];

// Most of this is written by Clone Fighter
global.output = function(text, color = c_orange, system = 1)
{
    var outputPrep = [text];

    if (string_count("\n", text) > 0)
        outputPrep = string_split(text, "\n");

    var outputLines = []
    var actuarialOutput = ""

    // First iterative; splitting further
    for (var o = 0; o < array_length(outputPrep); o++) {
        if (string_width("   " + outputPrep[o]) <= 624) {
            array_push(outputLines, outputPrep[o])
        } else {
            var processingLine = string_split(outputPrep[o], " ")

            for (var p = 0; p < array_length(processingLine); p++) {
                actuarialOutput += processingLine[p]

                if (p < (array_length(processingLine) - 1) && string_width("   " + actuarialOutput + processingLine[p+1]) > 624) {
                    array_push(outputLines, actuarialOutput)
                    actuarialOutput = ""
                } else {
                    actuarialOutput += " "
                }
            }
            array_push(outputLines, actuarialOutput)
            actuarialOutput = ""
        }
    }

    // Second iterative; actually setting the lines up
    for (var o = 0; o < array_length(outputLines); o++) 
	{
        array_push(global.ConsoleOutput,
        {
            Text: outputLines[o],
            LineColor: color,
    		//system tag
    		// -1 = "remove"; used for welcome messages explaining how console works.
    		//  0 = "user input"
    		//  1 = "system output"
    		System: system,
    		Timer: (system >= 1) ? 600 : 0,
            // So that the ">" is only drawn once
            DrawEntryCaret: ((o == 0) && (outputLines[o] != ""))
        });
    }

	with (oCheatPrompter)
		snap_to_bottom();
}
/// END