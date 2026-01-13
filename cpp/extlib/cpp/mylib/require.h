#pragma once

#include "luastate.h"

/**
 * This is a mock up of the Luau Require API and ancilliary structures to
 * figure out how to do a callback with a context object pointer for an
 * opaque context which is a Haxe object. This is passed in to Luau when
 * the Requirer is configured with luaopen_require() and is passed back to
 * each callback function registered in the luarequire_Configuration object
 * whenever they are invoked.
 */

/**
 * This code represents the LuaVM.
 */
typedef struct luarequire_Configuration
{
    // Returns whether requires are permitted from the given chunkname.
    bool (*is_require_allowed)(lua_State *L, void *ctx, const char *requirer_chunkname);
} luarequire_Configuration;

typedef void (*luarequire_Configuration_init)(luarequire_Configuration *config);

/**
 * A mock up of the luaopen_require function to configure a requirer.
 */
void luaopen_require(lua_State *L, luarequire_Configuration_init config_init, void *ctx);

// A test invoke function to call the is_require_allowed callback
void invoke_is_require_allowed(lua_State *L, const char *requirer_chunkname);
