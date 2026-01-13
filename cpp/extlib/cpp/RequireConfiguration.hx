package;

/**
 * This is a mock extern for the Luau require configuration object.
 * It only has one callback unlike the real configuration object which a number.
 */
@:structAccess
@:include("./mylib/require.h")
@:buildXml('
    <target  id="haxe">
		<lib name="../../extlib/cpp/mylib/x64/Debug/mylib.a" if="linux"/>
		<lib name="..\\..\\extlib\\cpp\\mylib\\x64\\Debug\\mylib.lib" if="windows"/>
	</target>
')
@:native("luarequire_Configuration")
extern class RequireConfiguration {
	public function new():Void;

	@:native("is_require_allowed")
	public var is_require_allowed:(L:cpp.RawPointer<LuaState>, ctx:cpp.RawPointer<cpp.Void>, requirer_chunkname:cpp.ConstCharStar) -> Bool;
}
