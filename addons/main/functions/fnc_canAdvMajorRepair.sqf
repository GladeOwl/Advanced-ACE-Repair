#include "..\script_component.hpp"
/*
 * Checks whether a unit can repair a portable vehicle part.
 *
 * Arguments:
 * 0: Unit attempting the repair <OBJECT>
 * 1: Portable part to repair <OBJECT>
 * 2: Hitpoint supplied by the ACE callback (unused) <STRING>
 *
 * Return Value:
 * Can repair the part <BOOL>
 *
 * Public: No
 */

params ["_unit", "_target", "_hitPoint"];
TRACE_3("params",_unit,_target,_hitPoint);

if !([_unit, _target, ["isNotDragging", "isNotCarrying", "isNotOnLadder"]] call ace_common_fnc_canInteractWith) exitWith {false};

private _hasSpareParts = [_unit, "advrepair_SpareParts"] call BIS_fnc_hasItem;

alive _target && {damage _target > 0} && {_hasSpareParts}
