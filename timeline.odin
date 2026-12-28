package ofx

import "core:c"

// -----------------------------------------------------------------------------
// TimeLine suite (ofxTimeLine.h)
// -----------------------------------------------------------------------------

OfxTimeLineSuiteV1 :: struct {
	getTime:       proc "c" (instance: rawptr, time: ^c.double) -> OfxStatus,
	gotoTime:      proc "c" (instance: rawptr, time: c.double) -> OfxStatus,
	getTimeBounds: proc "c" (instance: rawptr, firstTime: ^c.double, lastTime: ^c.double) -> OfxStatus,
}

// ofxTimeLine.h
kOfxTimeLineSuite :: "OfxTimeLineSuite"
