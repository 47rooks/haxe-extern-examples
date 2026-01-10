#pragma once

/// <summary>
/// This lua_State struct is a dummy for the real lua_State and contains
/// none of the complexity of the real struct because it should not
/// be required to test passing an array of <paramref name="luaL_Reg"/> structs.
/// </summary>
struct lua_State
{
    const char *state_name;
};
typedef struct lua_State lua_State;