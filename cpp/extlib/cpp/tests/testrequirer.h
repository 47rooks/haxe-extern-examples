#include "require.h"

void luarequire_config_init(luarequire_Configuration *config);

// Dummy context struct for testing
struct ctx_t
{
    int number_of_calls;
};
