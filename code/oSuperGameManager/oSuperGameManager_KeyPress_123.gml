/// PATCH

/// BEFORE
if (object_index != oSuperGameManager)
/// CODE
if (object_is_ancestor(object_index, oSingletonParent))
	continue;
/// END