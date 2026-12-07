/// IMPORT

with (oTitleMenu)
{
    goto_menu("Title", 0);
    
    for (var i = 0; i < array_length(CurrentOptions); i++)
    {
        if (CurrentOptions[i] == "Command Prompt")
        {
            SelectedOption = i;
            break;
        }
    }
}