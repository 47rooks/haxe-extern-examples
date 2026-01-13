package;

import LuaState;
import Require;
import RequireConfigurator;
import cpp.Function;
import utest.Assert;

/**
 * Tests for the simplified Luau require configuration.
 */
class TestRequire extends utest.Test {
	static public function is_require_allowed_callback(L:cpp.Pointer<LuaState>, ctx:cpp.Pointer<cpp.Void>, requirer_chunkname:String):Bool {
		trace('is_require_allowed_callback called with chunkname: $requirer_chunkname');
		// Access context if needed
		var context = cast ctx;
		// Example side effect
		// context.number_of_calls += 1;
		return true;
	} // FIXME remove when done

	// public function testExternCallbackFunctionPtr() {
	// 	var ctx = new FunctionPointerCtx();
	// 	ctx.init();
	// 	//  FIXME callback comes from C extern back to Haxe
	// 	var result = ctx.callFunctionPtr(5, 10);
	// 	trace('Result of function pointer call: $result');
	// }

	public function testRequireWithContext() {
		var ctx = new RequireCtx();
		var L = new LuaState();

		trace('ctx ptr addr ');
		trace(cpp.Pointer.addressOf(ctx).raw);
		Require.luaopenRequire(cpp.Pointer.addressOf(L).raw, cpp.Callable.fromStaticFunction(RequireConfigurator.configInit).call,
			CPPExternUtils.toVoidPointer(ctx));

		Require.invokeIsRequireAllowed(cpp.Pointer.addressOf(L).raw, "test_chunkname");

		// Verify callback fired by side-effect in the ctx data.
		Assert.equals(24, ctx.number_of_calls);
	}
	/*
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
	 */
}
