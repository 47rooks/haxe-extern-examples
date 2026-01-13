package;

/**
 * Helper function to get the pointer to an object which is compatible with
 * a C void *.
 * @param o the object to get the pointer to
 * @return cpp.RawPointer<cpp.Void>
 */
function toVoidPointer(o:Dynamic):cpp.RawPointer<cpp.Void> {
	return untyped __cpp__("o.GetPtr()");
}

/**
 * Helper function to create a Dynamic from a pointer to a Haxe object that
 * is passed from C as a simple RawPointer.
 * 
 * @param p the pointer.
 * @return Dynamic a Haxe object which may be cast to the final type as 
 * necessary.
 */
function fromVoidPointer(p:cpp.RawPointer<cpp.Void>):Dynamic {
	return untyped __cpp__("Dynamic(static_cast<hx::Object*>(p))");
}
