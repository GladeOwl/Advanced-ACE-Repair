#include "..\script_component.hpp"
/*
 * Classifies a vehicle hitpoint as an advanced-repair major part.
 * The returned definition is shared by interaction registration and the GUI.
 *
 * Arguments:
 * 0: Vehicle containing the hitpoint <OBJECT>
 * 1: Lowercase hitpoint name <STRING>
 * 2: Configured engine size <NUMBER>
 * 3: Configured engine type <STRING>
 * 4: Configured fuel-tank size <NUMBER>
 *
 * Return Value:
 * [ACE action suffix, GUI label, interaction distance, trace label], or []
 * when the hitpoint is not a supported major part <ARRAY>
 *
 * Public: No
 */

params ["_vehicle", "_hitPoint", "_engineSize", "_engineType", "_fuelTankSize"];

private _engineDefinition = {
    switch ([_engineSize, _engineType] joinString "") do {
        case "0piston":  {["Enginepistonsmall", "Piston Engine Small", 3, "engine"]};
        case "1piston":  {["Enginepistonmedium", "Piston Engine Medium", 3, "engine"]};
        case "2piston":  {["Enginepistonlarge", "Piston Engine Large", 3, "engine"]};
        case "1turbine": {["Engineturbinesmall", "Turbine Engine Small", 3, "engine"]};
        case "2turbine": {["Engineturbinelarge", "Turbine Engine Large", 3, "engine"]};
        default           {["Enginepistonmedium", "Piston Engine Medium", 3, "engine"]};
    }
};

if (_hitPoint in FUELTANK_HITPOINTS) exitWith {
    if (_fuelTankSize == 0) then {
        ["Fueltanksmall", "Fuel Tank Small", 3, "fuel tank"]
    } else {
        ["Fueltanklarge", "Fuel Tank Large", 3, "fuel tank"]
    }
};
if (_hitPoint in GUN_HITPOINTS) exitWith {["GunFCS", "Gun FCS", 3, "gun"]};
if (_hitPoint in TURRET_HITPOINTS) exitWith {["Turretdrive", "Turret Drive", 3, "turret"]};

// Aircraft categories are terminal to preserve the original hitpoint priority.
if (_vehicle isKindOf "Helicopter") exitWith {
    if (_hitPoint in ROTOR_HITPOINTS) exitWith {["RotorAssembly", "Rotor Assembly", 8, "rotor"]};
    if (_hitPoint == "hitavionics") exitWith {["Avionics", "Avionics", 3, "avionics"]};
    if (_hitPoint in HELIENGINE_HITPOINTS) exitWith {call _engineDefinition};
    []
};
if (_vehicle isKindOf "Plane") exitWith {
    if (_hitPoint == "hitavionics") exitWith {["Avionics", "Avionics", 3, "avionics"]};
    if (_hitPoint in ["hitengine", "hitengine2"]) exitWith {call _engineDefinition};
    if (_hitPoint in CONTROLSURFACES_HITPOINTS) exitWith {["Controlsurfaces", "Control Surfaces", 3, "control surface"]};
    []
};

if (_hitPoint == "hitengine") exitWith {call _engineDefinition};
if (_hitPoint in TRACK_HITPOINTS) exitWith {["Track", "Spare Track", 2, "track"]};

[]
