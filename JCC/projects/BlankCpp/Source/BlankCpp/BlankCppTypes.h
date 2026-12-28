#pragma once

// The benchmark's "widely included game header": every .cpp in this module includes it,
// so touching it rebuilds the whole module.

#include "CoreMinimal.h"

DECLARE_LOG_CATEGORY_EXTERN(LogBlankCpp, Log, All);

namespace BlankCpp
{
	inline constexpr int32 Version = 1;
}
