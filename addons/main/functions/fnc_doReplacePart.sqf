#include "..\script_component.hpp"
/*
 * Replaces a missing major part with a claimed portable part object.
 *
 * Arguments:
 * 0: Unit replacing the part <OBJECT>
 * 1: Vehicle receiving the part <OBJECT>
 * 2: Hitpoint to replace <STRING>
 * 3: Objects claimed by the ACE repair action <ARRAY>
 * 4: Part label used in warning messages <STRING>
 * 5: Text shown after replacement <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_unit", "_vehicle", "_hitPoint", "_claimedObjects", "_partLabel", "_displayText"];

_claimedObjects params [["_replacementPart", objNull]];
if (
    isNull _replacementPart ||
    {!([_unit, _replacementPart, ["isNotDragging", "isNotCarrying", "isNotOnLadder"]] call ace_common_fnc_canInteractWith)}
) exitWith {
    WARNING_2("Bad Claimed %1 %2",_partLabel,_claimedObjects);
};

// Replacement is valid only after the original part has been fully removed.
if (_vehicle getHitPointDamage _hitPoint < 1) exitWith {};

private _newHitPointDamage = damage _replacementPart;
if (_newHitPointDamage >= 1) exitWith {};

deleteVehicle _replacementPart;

// Preserve the replacement object's damage when installing it on the vehicle.
[QACEVAR(repair,setWheelHitPointDamage), [_vehicle, _hitPoint, _newHitPointDamage], _vehicle] call CBA_fnc_targetEvent;

if (ACEVAR(repair,DisplayTextOnRepair)) then {
    [_displayText] call ace_common_fnc_displayTextStructured;
};
