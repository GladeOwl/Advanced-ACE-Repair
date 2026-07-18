#include "..\script_component.hpp"

// Large parts are dragged because ACE cannot carry them in their intended form.
params ["_unit", "_vehicle", "_hitPoint"];
TRACE_3("params",_unit,_vehicle,_hitPoint);

[_unit, _vehicle, _hitPoint, "FL_parts_rotorassembly", localize LSTRING(RemovedRotorAssembly), false, "new rotorassembly created"] call FUNC(doRemovePart);
