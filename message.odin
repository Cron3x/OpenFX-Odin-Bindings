package ofx

// -----------------------------------------------------------------------------
// Message suite (ofxMessage.h)
// -----------------------------------------------------------------------------

OfxMessageSuiteV1 :: struct {
	message: proc "c" (
		handle: rawptr,
		messageType: cstring,
		messageId: cstring,
		format: cstring,
		#c_vararg args: ..any,
	) -> OfxStatus,
}

OfxMessageSuiteV2 :: struct {
	message: proc "c" (
		handle: rawptr,
		messageType: cstring,
		messageId: cstring,
		format: cstring,
		#c_vararg args: ..any,
	) -> OfxStatus,
	setPersistentMessage: proc "c" (
		handle: rawptr,
		messageType: cstring,
		messageId: cstring,
		format: cstring,
		#c_vararg args: ..any,
	) -> OfxStatus,
	clearPersistentMessage: proc "c" (handle: rawptr) -> OfxStatus,
}

// ofxMessage.h
kOfxMessageSuite    :: "OfxMessageSuite"
kOfxMessageFatal    :: "OfxMessageFatal"
kOfxMessageError    :: "OfxMessageError"
kOfxMessageWarning  :: "OfxMessageWarning"
kOfxMessageMessage  :: "OfxMessageMessage"
kOfxMessageLog      :: "OfxMessageLog"
kOfxMessageQuestion :: "OfxMessageQuestion"
