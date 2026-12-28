package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Parametric parameter suite (ofxParametricParam.h)
// -----------------------------------------------------------------------------

OfxParametricParameterSuiteV1 :: struct {
	parametricParamGetValue:               proc "c" (param: OfxParamHandle, curveIndex: c.int, time: OfxTime, parametricPosition: c.double, returnValue: ^c.double) -> OfxStatus,
	parametricParamGetNControlPoints:      proc "c" (param: OfxParamHandle, curveIndex: c.int, time: c.double, returnValue: ^c.int) -> OfxStatus,
	parametricParamGetNthControlPoint:     proc "c" (param: OfxParamHandle, curveIndex: c.int, time: c.double, nthCtl: c.int, key: ^c.double, value: ^c.double) -> OfxStatus,
	parametricParamSetNthControlPoint:     proc "c" (param: OfxParamHandle, curveIndex: c.int, time: c.double, nthCtl: c.int, key: c.double, value: c.double, addAnimationKey: bool) -> OfxStatus,
	parametricParamAddControlPoint:        proc "c" (param: OfxParamHandle, curveIndex: c.int, time: c.double, key: c.double, value: c.double, addAnimationKey: bool) -> OfxStatus,
	parametricParamDeleteControlPoint:     proc "c" (param: OfxParamHandle, curveIndex: c.int, nthCtl: c.int) -> OfxStatus,
	parametricParamDeleteAllControlPoints: proc "c" (param: OfxParamHandle, curveIndex: c.int) -> OfxStatus,
}

// ofxParametricParam.h
kOfxParametricParameterSuite                 :: "OfxParametricParameterSuite"
kOfxParamTypeParametric                      :: "OfxParamTypeParametric"
kOfxParamPropParametricDimension             :: "OfxParamPropParametricDimension"
kOfxParamPropParametricUIColour              :: "OfxParamPropParametricUIColour"
kOfxParamPropParametricInteractBackground    :: "OfxParamPropParametricInteractBackground"
kOfxParamHostPropSupportsParametricAnimation :: "OfxParamHostPropSupportsParametricAnimation"
kOfxParamPropParametricRange                 :: "OfxParamPropParametricRange"
