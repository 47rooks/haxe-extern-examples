package;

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
	public var is_require_allowed:(L:cpp.Pointer<LuaState>, ctx:cpp.Pointer<Dynamic>, requirer_chunkname:String) -> Bool;
}
