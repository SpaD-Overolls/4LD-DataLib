/// PATCH

/// BEFORE
if (object_index != oSuperGameManager)
/// CODE
if (object_is_ancestor(object_index, oSingletonParent))
	continue;
/// END

/// BEFORE
if (!(keyboard_check(ord("C")) && keyboard_check(ord("D"))))
/// CODE
if (keyboard_check(vk_shift))
{
    if (!is_debug_overlay_open())
    {
        show_debug_overlay(true);
    }
    else
    {
        show_debug_overlay(false);
    }
}
/// END