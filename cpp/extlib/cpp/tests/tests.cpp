#include "arrayexamples.h"
#include "basictypes.h"
#include "callbackexamples.h"
#include "stringexamples.h"
#include "require.h"
#include "testrequirer.h"

#include <iostream>
#include <string>
#include <cassert>

int add(int a, int b)
{
    return a + b;
}

int main()
{
    // ArrayExamples tests
    {
        ArrayExamples ae;
        std::string inStr{"this is my string"};
        std::string rv = ae.appendToString(inStr);
        std::cout << "appendToString: " << rv << std::endl;
        assert(rv == "this is my stringSUFFIX");

        rv = ae.getMyStr();
        std::cout << "getMyStr: " << rv << std::endl;
        assert(rv == "This is my internal string");
    }

    // BasicTypes tests
    {
        BasicTypes bt{10, false};
        assert(bt.getInt() == 10);

        bt = BasicTypes{11, false};
        assert(11 == *bt.getIntPtr());

        bt = BasicTypes{12, false};
        assert(12 == bt.getIntRef());

        bt = BasicTypes{0, false};
        assert(!bt.getBool());

        assert(!*bt.getBoolPtr());

        bt = BasicTypes{0, true};
        assert(bt.getBoolRef());

        bt = BasicTypes{0, false};
        assert(bt.sum(3, 5) == 8);

        int rv;
        bt.sumOutParam(23, 7, &rv);
        assert(rv == 30);
    }

    // CallbackExamples tests
    {
        CallbackExamples ce(add);
        assert(ce.invoke(12, 15) == 27);
    }

    // StringExamples tests
    {
        StringExamples se = StringExamples("hello world");
        assert(std::string(se.get_string()) == "hello world");

        se.set_string("goodbye");
        assert(std::string(se.get_string()) == "goodbye");

        StringExamples *se_ptr = new StringExamples("hello world");
        se_ptr->set_string("goodbye");
        delete se_ptr;
    }

    // Function pointer context tests
    {
        // This particular test represents a Lua host program that is
        // configuring a Lua require system with a callback to determine
        // whether requires are allowed from a given chunkname.

        // FIXME - basically this is the thing we want to test
        // luaopen_require(L, requireConfigInit, createCliRequireContext(L));

        // Test 1
        // Initially verify that we can callback to requireConfigInit to
        // setup the luarequire_Configuration struct correctly.
        std::cout << "Test 1 luarequire_config_init..." << std::endl;
        luarequire_Configuration config;
        luarequire_config_init(&config);
        assert(config.is_require_allowed != nullptr);

        // Test 2
        // Then verify that we can pass config init fn to C
        // Cannot verify this directly, so verify in test 3 below.
        std::cout << "Test 2 luaopen_require..." << std::endl;
        lua_State L = {"Test Lua State"};

        ctx_t ctx{17};
        luaopen_require(&L, luarequire_config_init, &ctx);

        // Finally test that a callback from C can indirect through the
        // function pointer in the context properly.
        std::cout << "Test 3 verify that the callback can be called..." << std::endl;
        std::cout << "is_require_allowed before invoke: " << ctx.number_of_calls << std::endl;

        invoke_is_require_allowed(&L, &ctx, "allowed_chunk");

        std::cout << "is_require_allowed after invoke: " << ctx.number_of_calls << std::endl;
        assert(ctx.number_of_calls == 18);
    }

    std::cout << "All tests passed!" << std::endl;
    return 0;
}
