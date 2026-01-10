package;

import LuaState;
import RequireConfiguration;
import RequireCtxData;

@:cppNamespaceCode('
#include <iostream>
#include <lua.h>
#include "../include/RequireCtx.h"
#include "../include/RequireCtxData.h"

bool is_require_allowed_cbk(lua_State *L, void *ctx, const char *requirer_chunkname)
{
	std::cout << "callback:entered" << std::endl;
	std::cout << "trampoline fn addr " << (void *)is_require_allowed_cbk << std::endl;
	// auto ctx_ = static_cast<RequireCtx_obj *>(ctx);
	auto ctx_ = ::cpp::Pointer<RequireCtx_obj>(ctx);
	auto data = ::cpp::Pointer<RequireCtxData_obj>(&(ctx_->get_value().data));
	// auto data = ctx_->data;
	std::cout << "ctx ptr " << ctx_->get_value() << std::endl;
    auto cb = Dynamic(&(ctx_->get_value().is_require_allowed));
	// auto cb = ctx_->is_require_allowed;
    std::cout << "about call cb()" << std::endl;
	std::cout << "callback:L:" << L << std::endl;
	::cpp::Pointer<lua_State> statePtr = ::cpp::Pointer<lua_State>(L);
	// ::cpp::Pointer<RequireCtxData> ctxPtr = ::cpp::Pointer<RequireCtxData>(data);
	// ::cpp::Pointer<RequireCtxData> ctxPtr = static_cast<::cpp::Pointer<RequireCtxData>>(data);
	auto ctxPtr = data;
	// std::cout << "calling cb " << cb.mPtr << std::endl;
	std::cout << "calling cb " << cb.mPtr << std::endl;
	std::cout << "statePtr " << statePtr << std::endl;
	std::cout << "ctxPtr " << ctxPtr << std::endl;
	std::cout << "ctxPtr number_of_calls " << ctxPtr->get_value().number_of_calls << std::endl;
	std::cout << "requirer_chunkname " << requirer_chunkname << std::endl;
    bool rv = cb(statePtr, ctxPtr, requirer_chunkname);
	std::cout << "called cb rv=" << rv << std::endl;
    return rv;
}
')
class RequireConfigurator {
	@:native("is_require_allowed_cbk")
	extern static function is_require_allowed_cbk(L:cpp.Pointer<LuaState>, ctx:cpp.Pointer<Dynamic>, requirer_chunkname:String):Bool;

	public static function configInit(config:cpp.RawPointer<RequireConfiguration>):Void {
		config[0].is_require_allowed = is_require_allowed_cbk;
	}
}
