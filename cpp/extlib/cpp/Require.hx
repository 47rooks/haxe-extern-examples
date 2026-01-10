package;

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

	@:native("invoke_is_require_allowed")
	static function invokeIsRequireAllowed(L:cpp.RawPointer<LuaState>, ctx:cpp.RawPointer<Dynamic>, requirer_chunkname:String):Void;
}
