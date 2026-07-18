#include "..\script_component.hpp"
/*
 * Builds and caches the major-hitpoint data displayed by the repair GUI.
 *
 * Arguments:
 * 0: Vehicle to inspect <OBJECT>
 *
 * Return Value:
 * [major hitpoints, corresponding part labels, ACE action suffixes] <ARRAY>
 *
 * Public: No
 */

params ["_vehicle"];

private _majorParts = _vehicle call FUNC(getVehicleMajorParts);
private _majorPartsCache = [
    _majorParts apply {_x select 0},
    _majorParts apply {_x select 4},
    _majorParts apply {_x select 3}
];

_vehicle setVariable ["HitpointsMajorVar", _majorPartsCache];

_majorPartsCache
