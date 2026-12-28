package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Property suite (ofxProperty.h)
// -----------------------------------------------------------------------------

OfxPropertySuiteV1 :: struct {
	propSetPointer:    proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: rawptr) -> OfxStatus,
	propSetString:     proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: cstring) -> OfxStatus,
	propSetDouble:     proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: c.double) -> OfxStatus,
	propSetInt:        proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: c.int) -> OfxStatus,
	propSetPointerN:   proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]rawptr) -> OfxStatus,
	propSetStringN:    proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]cstring) -> OfxStatus,
	propSetDoubleN:    proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]c.double) -> OfxStatus,
	propSetIntN:       proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]c.int) -> OfxStatus,
	propGetPointer:    proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: ^rawptr) -> OfxStatus,
	propGetString:     proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: ^cstring) -> OfxStatus,
	propGetDouble:     proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: ^c.double) -> OfxStatus,
	propGetInt:        proc "c" (properties: OfxPropertySetHandle, property: cstring, index: c.int, value: ^c.int) -> OfxStatus,
	propGetPointerN:   proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]rawptr) -> OfxStatus,
	propGetStringN:    proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]cstring) -> OfxStatus,
	propGetDoubleN:    proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]c.double) -> OfxStatus,
	propGetIntN:       proc "c" (properties: OfxPropertySetHandle, property: cstring, count: c.int, value: [^]c.int) -> OfxStatus,
	propReset:         proc "c" (properties: OfxPropertySetHandle, property: cstring) -> OfxStatus,
	propGetDimension:  proc "c" (properties: OfxPropertySetHandle, property: cstring, count: ^c.int) -> OfxStatus,
}

// ofxProperty.h
kOfxPropertySuite :: "OfxPropertySuite"
