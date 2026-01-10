package;

@:structAccess
@:include("./mylib/luastate.h")
@:buildXml('
    <target  id="haxe">
		<lib name="../../extlib/cpp/mylib/x64/Debug/mylib.a" if="linux"/>
		<lib name="..\\..\\extlib\\cpp\\mylib\\x64\\Debug\\mylib.lib" if="windows"/>
	</target>
')
@:native("lua_State")
extern class LuaState {
	public function new():Void;
}
