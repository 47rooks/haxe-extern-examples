package;

import LuaState;
import RequireCtxData;

function is_require_allowed_fn(L:cpp.Star<LuaState>, ctx:cpp.Star<RequireCtxData>, requirer_chunkname:String):Bool {
	trace('it is me !!!');
	trace('is_require_allowed_fn called with chunkname: $requirer_chunkname');
	// Example side effect
	ctx.number_of_calls += 1;
	return true;
}

class RequireCtx {
	public var is_require_allowed:(L:cpp.Star<LuaState>, ctx:cpp.Star<RequireCtxData>, requirer_chunkname:String) -> Bool;

	public var data:RequireCtxData;

	public function new() {
		data = new RequireCtxData();
		this.is_require_allowed = is_require_allowed_fn;
	}
}
