package;

/**
 * This is an extern over the mock of the Luau Require API.
 */
@:include("./mylib/require.h")
@:buildXml('

    <target  id="haxe">
		<lib name="../../extlib/cpp/mylib/x64/Debug/mylib.a" if="linux"/>
		<lib name="..\\..\\extlib\\cpp\\mylib\\x64\\Debug\\mylib.lib" if="windows"/>
	</target>
')
extern class Require {
	@:native("luaopen_require")
	static function luaopenRequire(L:cpp.RawPointer<LuaState>, config_init:Dynamic, ctx:cpp.RawPointer<Dynamic>):Void;

	/**
	 * This is just a dummy function to mock up how Luau would call the
	 * registered Requirer functions.
	 * @param L the Lua state
	 * @param requirer_chunkname the chunk name that is invoking require
	 */
	@:native("invoke_is_require_allowed")
	static function invokeIsRequireAllowed(L:cpp.RawPointer<LuaState>, requirer_chunkname:String):Void;
}
