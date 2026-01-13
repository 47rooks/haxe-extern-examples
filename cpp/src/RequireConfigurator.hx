package;

import LuaState;
import RequireConfiguration;
import RequireCtx;

/**
 * This configures a Requirer implementation.
 */
class RequireConfigurator {
	static function is_require_allowed_cbk(L:cpp.RawPointer<LuaState>, ctx:cpp.RawPointer<cpp.Void>, requirer_chunkname:cpp.ConstCharStar):Bool {
		trace('requirer chunk name=${requirer_chunkname}');
		var reqCtx:RequireCtx = CPPExternUtils.fromVoidPointer(ctx);
		trace('number of calls=${reqCtx.number_of_calls}');
		reqCtx.number_of_calls = 24;
		return true;
	}

	/**
	 * Configure the RequireConfiguration setting all the callback functions.
	 * @param config the require configuration object to populate
	 */
	public static function configInit(config:cpp.Star<RequireConfiguration>):Void {
		config.is_require_allowed = cpp.Callable.fromStaticFunction(RequireConfigurator.is_require_allowed_cbk).call;
	}
}
