
#include <stdio.h>

#include "require.h"
#include "testrequirer.h"

bool is_require_allowed_callback(lua_State *L, void *ctx, const char *requirer_chunkname)
{
    // For testing purposes, let's allow requires from chunknames that
    // start with "allowed_" and disallow others.
    // if (strncmp(requirer_chunkname, "allowed_", 8) == 0)
    // {
    //     return true;
    // }
    printf("is_require_allowed_callback called with chunkname: %s\n", requirer_chunkname);
    ctx_t *context = static_cast<ctx_t *>(ctx);

    // Enact a side effect to demonstrate context usage
    printf("Context info: %d\n", context->number_of_calls);
    context->number_of_calls += 1;
    return false;
}

void luarequire_config_init(luarequire_Configuration *config)
{
    printf("luarequire_config_init called\n");
    config->is_require_allowed = is_require_allowed_callback;
}
