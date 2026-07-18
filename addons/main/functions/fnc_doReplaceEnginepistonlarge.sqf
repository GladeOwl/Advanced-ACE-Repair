#include "..\script_component.hpp"

// Preserve the ACE callback signature and delegate the shared replacement work.
params ["_unit", "_vehicle", "_hitPoint", "", "", "", "_claimedObjects"];
TRACE_4("params",_unit,_vehicle,_hitPoint,_claimedObjects);

[_unit, _vehicle, _hitPoint, _claimedObjects, "enginepistonlarge", LSTRING(ReplacedEnginepistonlarge)] call FUNC(doReplacePart);
