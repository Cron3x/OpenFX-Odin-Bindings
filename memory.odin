package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Memory suite (ofxMemory.h)
// -----------------------------------------------------------------------------

OfxMemorySuiteV1 :: struct {
	memoryAlloc: proc "c" (handle: rawptr, nBytes: c.size_t, allocatedData: ^rawptr) -> OfxStatus,
	memoryFree:  proc "c" (allocatedData: rawptr) -> OfxStatus,
}

// ofxMemory.h
kOfxMemorySuite :: "OfxMemorySuite"
