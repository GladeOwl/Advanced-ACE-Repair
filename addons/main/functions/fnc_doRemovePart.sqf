#include "..\script_component.hpp"
/*
 * Removes an intact major part from a vehicle and spawns its portable object.
 * Part-specific callbacks delegate here so the shared removal sequence has one
 * implementation while ACE config callbacks retain their existing names.
 *
 * Arguments:
 * 0: Unit removing the part <OBJECT>
 * 1: Vehicle containing the part <OBJECT>
 * 2: Hitpoint to remove <STRING>
 * 3: Class of the portable part to spawn <STRING>
 * 4: Text shown after removal <STRING>
 * 5: Carry the spawned part; false starts dragging it <BOOL>
 * 6: Trace message used when the part is spawned <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_vehicle", "_hitPoint", "_partClass", "_displayText", "_carryPart", "_traceMessage"];

private _hitPointDamage = _vehicle getHitPointDamage _hitPoint;

// A destroyed hitpoint also represents a part that has already been removed.
if (_hitPointDamage >= 1) exitWith {};

// Prevent the newly spawned object from colliding with and injuring the unit.
[QACEVAR(common,fixCollision), _unit] call CBA_fnc_localEvent;

private _part = [_partClass, getPosASL _unit, _hitPointDamage] call ace_repair_fnc_spawnObject;
TRACE_2(_traceMessage,_part,damage _part);

// ACE uses the wheel damage event for arbitrary vehicle hitpoints as well.
[QACEVAR(repair,setWheelHitPointDamage), [_vehicle, _hitPoint, 1], _vehicle] call CBA_fnc_targetEvent;

if (ACEVAR(repair,DisplayTextOnRepair)) then {
    [_displayText] call ace_common_fnc_displayTextStructured;
};

if (_carryPart) then {
    [_unit, _part] call ace_dragging_fnc_startcarry;
} else {
    [_unit, _part] call ace_dragging_fnc_startdrag;
};
