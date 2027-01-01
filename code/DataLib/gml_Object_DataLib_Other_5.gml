/// IMPORT

// room end code to clear out objects from the listeners
var signals = struct_keys(SignalListeners)
var hooks = struct_keys(Hooks)
for (var i = 0; i < array_length(signals); i++)
{
    struct_get(SignalListeners, signals[i]).Objects = []
}
for (var i = 0; i < array_length(hooks); i++)
{
    struct_get(SignalListeners, hooks[i]).Objects = []
}