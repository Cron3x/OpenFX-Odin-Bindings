package ofx

// -----------------------------------------------------------------------------
// Interact suite (ofxInteract.h)
// -----------------------------------------------------------------------------

OfxInteract :: struct {}
OfxInteractHandle :: ^OfxInteract

OfxInteractSuiteV1 :: struct {
	interactSwapBuffers:    proc "c" (interactInstance: OfxInteractHandle) -> OfxStatus,
	interactRedraw:         proc "c" (interactInstance: OfxInteractHandle) -> OfxStatus,
	interactGetPropertySet: proc "c" (interactInstance: OfxInteractHandle, property: ^OfxPropertySetHandle) -> OfxStatus,
}

// ofxInteract.h
kOfxInteractSuite                   :: "OfxInteractSuite"
kOfxInteractPropSlaveToParam        :: "OfxInteractPropSlaveToParam"
kOfxInteractPropPixelScale          :: "OfxInteractPropPixelScale"
kOfxInteractPropBackgroundColour    :: "OfxInteractPropBackgroundColour"
kOfxInteractPropSuggestedColour     :: "OfxInteractPropSuggestedColour"
kOfxInteractPropPenPosition         :: "OfxInteractPropPenPosition"
kOfxInteractPropPenViewportPosition :: "OfxInteractPropPenViewportPosition"
kOfxInteractPropPenPressure         :: "OfxInteractPropPenPressure"
kOfxInteractPropBitDepth            :: "OfxInteractPropBitDepth"
kOfxInteractPropHasAlpha            :: "OfxInteractPropHasAlpha"
kOfxActionDescribeInteract          :: kOfxActionDescribe
kOfxActionCreateInstanceInteract    :: kOfxActionCreateInstance
kOfxActionDestroyInstanceInteract   :: kOfxActionDestroyInstance
kOfxInteractActionDraw              :: "OfxInteractActionDraw"
kOfxInteractActionPenMotion         :: "OfxInteractActionPenMotion"
kOfxInteractActionPenDown           :: "OfxInteractActionPenDown"
kOfxInteractActionPenUp             :: "OfxInteractActionPenUp"
kOfxInteractActionKeyDown           :: "OfxInteractActionKeyDown"
kOfxInteractActionKeyUp             :: "OfxInteractActionKeyUp"
kOfxInteractActionKeyRepeat         :: "OfxInteractActionKeyRepeat"
kOfxInteractActionGainFocus         :: "OfxInteractActionGainFocus"
kOfxInteractActionLoseFocus         :: "OfxInteractActionLoseFocus"
