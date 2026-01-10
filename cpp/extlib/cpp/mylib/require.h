#pragma once

#include "luastate.h"

/**
 * This code represents the LuaVM.
 */
typedef struct luarequire_Configuration
{
    // Returns whether requires are permitted from the given chunkname.
    bool (*is_require_allowed)(lua_State *L, void *ctx, const char *requirer_chunkname);
} luarequire_Configuration;

typedef void (*luarequire_Configuration_init)(luarequire_Configuration *config);

void luaopen_require(lua_State *L, luarequire_Configuration_init config_init, void *ctx);

// Just a test invoke function to call the is_require_allowed callback
void invoke_is_require_allowed(lua_State *L, void *ctx, const char *requirer_chunkname);
