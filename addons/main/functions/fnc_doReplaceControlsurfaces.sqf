#include "..\script_component.hpp"

// Preserve the ACE callback signature and delegate the shared replacement work.
params ["_unit", "_vehicle", "_hitPoint", "", "", "", "_claimedObjects"];
TRACE_4("params",_unit,_vehicle,_hitPoint,_claimedObjects);

[_unit, _vehicle, _hitPoint, _claimedObjects, "Controlsurfaces", LSTRING(ReplacedControlsurfaces)] call FUNC(doReplacePart);
