#include "..\script_component.hpp"

// Keep the config-facing callback small; doRemovePart owns the shared workflow.
params ["_unit", "_vehicle", "_hitPoint"];
TRACE_3("params",_unit,_vehicle,_hitPoint);

[_unit, _vehicle, _hitPoint, "FL_parts_controlsurfaces", localize LSTRING(RemovedControlsurfaces), true, "new controlsurfaces created"] call FUNC(doRemovePart);
