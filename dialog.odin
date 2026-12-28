package ofx

// -----------------------------------------------------------------------------
// Dialog suite (ofxDialog.h)
// -----------------------------------------------------------------------------

OfxDialogSuiteV1 :: struct {
	RequestDialog:       proc "c" (user_data: rawptr) -> OfxStatus,
	NotifyRedrawPending: proc "c" () -> OfxStatus,
}

// ofxDialog.h
kOfxDialogSuite  :: "OfxDialogSuite"
kOfxActionDialog :: "OfxActionDialog"
