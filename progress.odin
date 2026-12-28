package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Progress suite (ofxProgress.h)
// -----------------------------------------------------------------------------

OfxProgressSuiteV1 :: struct {
	progressStart:  proc "c" (effectInstance: rawptr, label: cstring) -> OfxStatus,
	progressUpdate: proc "c" (effectInstance: rawptr, progress: c.double) -> OfxStatus,
	progressEnd:    proc "c" (effectInstance: rawptr) -> OfxStatus,
}

OfxProgressSuiteV2 :: struct {
	progressStart:  proc "c" (effectInstance: rawptr, message: cstring, messageid: cstring) -> OfxStatus,
	progressUpdate: proc "c" (effectInstance: rawptr, progress: c.double) -> OfxStatus,
	progressEnd:    proc "c" (effectInstance: rawptr) -> OfxStatus,
}

// ofxProgress.h
kOfxProgressSuite :: "OfxProgressSuite"
