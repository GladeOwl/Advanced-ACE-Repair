#include "..\script_component.hpp"

// ACE_Track follows the same major-part removal workflow as custom parts.
params ["_unit", "_vehicle", "_hitPoint"];
TRACE_3("params",_unit,_vehicle,_hitPoint);

[_unit, _vehicle, _hitPoint, "ACE_Track", localize ACESTRING(RemovedTrack), true, "new track created"] call FUNC(doRemovePart);
