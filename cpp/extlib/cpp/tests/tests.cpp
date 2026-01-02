#include "arrayexamples.h"
#include "basictypes.h"
#include "callbackexamples.h"
#include "stringexamples.h"

#include <iostream>
#include <string>
#include <cassert>

int add(int a, int b) {
	return a + b;
}

int main() {
    // ArrayExamples tests
    {
        ArrayExamples ae;
        std::string inStr{ "this is my string" };
        std::string rv = ae.appendToString(inStr);
        std::cout << "appendToString: " << rv << std::endl;
        assert(rv == "this is my stringSUFFIX");

        rv = ae.getMyStr();
        std::cout << "getMyStr: " << rv << std::endl;
        assert(rv == "This is my internal string");
    }

    // BasicTypes tests
    {
        BasicTypes bt{ 10, false };
        assert(bt.getInt() == 10);

        bt = BasicTypes{ 11, false };
        assert(11 == *bt.getIntPtr());

        bt = BasicTypes{ 12, false };
        assert(12 == bt.getIntRef());

        bt = BasicTypes{ 0, false };
        assert(!bt.getBool());

        assert(!*bt.getBoolPtr());

        bt = BasicTypes{ 0, true };
        assert(bt.getBoolRef());

        bt = BasicTypes{ 0, false };
        assert(bt.sum(3, 5) == 8);

        int rv;
        bt.sumOutParam(23, 7, &rv);
        assert(rv == 30);
    }

    // CallbackExamples tests
    {
        CallbackExamples ce(add);
        assert(ce.invoke(12, 15) == 27);
    }

    // StringExamples tests
    {
        StringExamples se = StringExamples("hello world");
        assert(std::string(se.get_string()) == "hello world");

        se.set_string("goodbye");
        assert(std::string(se.get_string()) == "goodbye");

        StringExamples *se_ptr = new StringExamples("hello world");
        se_ptr->set_string("goodbye");
        delete se_ptr;
    }

    std::cout << "All tests passed!" << std::endl;
    return 0;
}
