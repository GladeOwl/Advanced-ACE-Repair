#include "..\script_component.hpp"
/*
 * Checks whether a unit can open the advanced repair dialog for a vehicle.
 *
 * Arguments:
 * 0: Unit opening the dialog <OBJECT>
 * 1: Target vehicle <OBJECT>
 * 2: Hitpoint supplied by the ACE callback (unused) <STRING>
 *
 * Return Value:
 * Can open the dialog <BOOL>
 *
 * Public: No
 */

params ["_unit", "_target", "_hitPoint"];
TRACE_3("params",_unit,_target,_hitPoint);

if !([_unit, _target, ["isNotDragging", "isNotCarrying", "isNotOnLadder"]] call ace_common_fnc_canInteractWith) exitWith {false};
if (side _unit getFriend side _target < 0.6 || locked _target > 1 || isEngineOn _target) exitWith {false};

true;
