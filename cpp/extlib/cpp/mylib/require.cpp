#include "require.h"
#include <iostream>

/**
 * Mock up of the C layer storing the passed in configuration object.
 */
static luarequire_Configuration *config;

/**
 * Mock up of the opaque requirer context being stored in the Luau engine.
 */
static void *requirer_ctx;

void luaopen_require(lua_State *L, luarequire_Configuration_init config_init, void *ctx)
{
    // This function would normally set up the Lua require system
    // using the provided configuration and context.
    // For this example, we'll leave it empty.
    config = static_cast<luarequire_Configuration *>(malloc(sizeof(luarequire_Configuration)));
    requirer_ctx = ctx;

    config_init(config);

    std::cout << "luaopen_require called config_init: " << (void *)config->is_require_allowed << std::endl;
}

void invoke_is_require_allowed(lua_State *L, const char *requirer_chunkname)
{
    if (config)
    {
        if (config->is_require_allowed)
        {
            std::cout << "invoking is_require_allowed_cbk with " << requirer_ctx << std::endl;
            bool allowed = config->is_require_allowed(L, requirer_ctx, requirer_chunkname);
            std::cout << "invoked is_require_allowed_cbk: " << requirer_chunkname << " allowed: " << allowed << std::endl;
        }
        else
        {
            std::cout << "invoke_is_require_allowed: is_require_allowed function pointer is null." << std::endl;
        }
    }
}