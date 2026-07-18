#include "..\script_component.hpp"

// ACE_Wheel follows the same major-part removal workflow as custom parts.
params ["_unit", "_vehicle", "_hitPoint"];
TRACE_3("params",_unit,_vehicle,_hitPoint);

[_unit, _vehicle, _hitPoint, "ACE_Wheel", localize ACESTRING(RemovedWheel), true, "new wheel created"] call FUNC(doRemovePart);
