#define COMPONENT BwMod_Puma
#define COMPONENT_BEAUTIFIED BwMod Puma
#include "\z\PzGrenBtl402\addons\Main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define CBA_DEBUG_SYNCHRONOUS

#ifdef DEBUG_ENABLED_BWMOD_PUMA
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_BWMOD_PUMA
    #define DEBUG_SETTINGS DEBUG_SETTINGS_BWMOD_PUMA
#endif

#include "\z\PzGrenBtl402\addons\Main\script_macros.hpp"
#include "\a3\ui_f\hpp\defineDIKCodes.inc"

#define MAX_NUM_CAMERAS 5

#define MUSS_MODE_JAMMING 0
#define MUSS_MODE_TURRET_ROTATION 1
#define MUSS_MODE_SMOKE 2
#define DEFAULT_MUSS_MODE MUSS_MODE_SMOKE

// Same as in https://git.koffeinflummi.de/bwmod-team/bwa3-public/-/blob/master/bwa3_puma/script_component.h
#define MIN_DISTANCE -1
#define MAX_DISTANCE 9999

#define IDC_DIGIT_1 1205
#define IDC_DIGIT_2 1206
#define IDC_DIGIT_3 1207
#define IDC_DIGIT_4 1208
