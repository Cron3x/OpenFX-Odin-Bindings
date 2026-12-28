package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Parameter suite (ofxParam.h)
// -----------------------------------------------------------------------------

OfxParamStruct :: struct {}
OfxParamHandle :: ^OfxParamStruct

OfxParamSetStruct :: struct {}
OfxParamSetHandle :: ^OfxParamSetStruct

OfxBytes :: struct {
	data:   [^]c.uchar,
	length: c.size_t,
}

OfxCustomParamInterpFuncV1 :: proc "c" (
	instance: OfxParamSetHandle,
	inArgs: OfxPropertySetHandle,
	outArgs: OfxPropertySetHandle,
) -> OfxStatus

OfxParameterSuiteV1 :: struct {
	paramDefine:       proc "c" (paramSet: OfxParamSetHandle, paramType: cstring, name: cstring, propertySet: ^OfxPropertySetHandle) -> OfxStatus,
	paramGetHandle:    proc "c" (paramSet: OfxParamSetHandle, name: cstring, param: ^OfxParamHandle, propertySet: ^OfxPropertySetHandle) -> OfxStatus,
	paramSetGetPropertySet: proc "c" (paramSet: OfxParamSetHandle, propHandle: ^OfxPropertySetHandle) -> OfxStatus,
	paramGetPropertySet:    proc "c" (param: OfxParamHandle, propHandle: ^OfxPropertySetHandle) -> OfxStatus,
	paramGetValue:          proc "c" (paramHandle: OfxParamHandle, #c_vararg args: ..any) -> OfxStatus,
	paramGetValueAtTime:    proc "c" (paramHandle: OfxParamHandle, time: OfxTime, #c_vararg args: ..any) -> OfxStatus,
	paramGetDerivative:     proc "c" (paramHandle: OfxParamHandle, time: OfxTime, #c_vararg args: ..any) -> OfxStatus,
	paramGetIntegral:       proc "c" (paramHandle: OfxParamHandle, time1: OfxTime, time2: OfxTime, #c_vararg args: ..any) -> OfxStatus,
	paramSetValue:          proc "c" (paramHandle: OfxParamHandle, #c_vararg args: ..any) -> OfxStatus,
	paramSetValueAtTime:    proc "c" (paramHandle: OfxParamHandle, time: OfxTime, #c_vararg args: ..any) -> OfxStatus,
	paramGetNumKeys:        proc "c" (paramHandle: OfxParamHandle, numberOfKeys: ^c.uint) -> OfxStatus,
	paramGetKeyTime:        proc "c" (paramHandle: OfxParamHandle, nthKey: c.uint, time: ^OfxTime) -> OfxStatus,
	paramGetKeyIndex:       proc "c" (paramHandle: OfxParamHandle, time: OfxTime, direction: c.int, index: ^c.int) -> OfxStatus,
	paramDeleteKey:         proc "c" (paramHandle: OfxParamHandle, time: OfxTime) -> OfxStatus,
	paramDeleteAllKeys:     proc "c" (paramHandle: OfxParamHandle) -> OfxStatus,
	paramCopy:              proc "c" (paramTo: OfxParamHandle, paramFrom: OfxParamHandle, dstOffset: OfxTime, frameRange: ^OfxRangeD) -> OfxStatus,
	paramEditBegin:         proc "c" (paramSet: OfxParamSetHandle, name: cstring) -> OfxStatus,
	paramEditEnd:           proc "c" (paramSet: OfxParamSetHandle) -> OfxStatus,
}

// ofxParam.h
kOfxParameterSuite                          :: "OfxParameterSuite"
kOfxTypeParameter                           :: "OfxTypeParameter"
kOfxTypeParameterInstance                   :: "OfxTypeParameterInstance"
kOfxParamTypeInteger                        :: "OfxParamTypeInteger"
kOfxParamTypeDouble                         :: "OfxParamTypeDouble"
kOfxParamTypeBoolean                        :: "OfxParamTypeBoolean"
kOfxParamTypeChoice                         :: "OfxParamTypeChoice"
kOfxParamTypeStrChoice                      :: "OfxParamTypeStrChoice"
kOfxParamTypeRGBA                           :: "OfxParamTypeRGBA"
kOfxParamTypeRGB                            :: "OfxParamTypeRGB"
kOfxParamTypeDouble2D                       :: "OfxParamTypeDouble2D"
kOfxParamTypeInteger2D                      :: "OfxParamTypeInteger2D"
kOfxParamTypeDouble3D                       :: "OfxParamTypeDouble3D"
kOfxParamTypeInteger3D                      :: "OfxParamTypeInteger3D"
kOfxParamTypeString                         :: "OfxParamTypeString"
kOfxParamTypeCustom                         :: "OfxParamTypeCustom"
kOfxParamTypeBytes                          :: "OfxParamTypeBytes"
kOfxParamTypeGroup                          :: "OfxParamTypeGroup"
kOfxParamTypePage                           :: "OfxParamTypePage"
kOfxParamTypePushButton                     :: "OfxParamTypePushButton"
kOfxParamHostPropSupportsCustomAnimation    :: "OfxParamHostPropSupportsCustomAnimation"
kOfxParamHostPropSupportsStringAnimation    :: "OfxParamHostPropSupportsStringAnimation"
kOfxParamHostPropSupportsBooleanAnimation   :: "OfxParamHostPropSupportsBooleanAnimation"
kOfxParamHostPropSupportsChoiceAnimation    :: "OfxParamHostPropSupportsChoiceAnimation"
kOfxParamHostPropSupportsCustomInteract     :: "OfxParamHostPropSupportsCustomInteract"
kOfxParamHostPropMaxParameters              :: "OfxParamHostPropMaxParameters"
kOfxParamHostPropMaxPages                   :: "OfxParamHostPropMaxPages"
kOfxParamHostPropPageRowColumnCount         :: "OfxParamHostPropPageRowColumnCount"
kOfxParamPageSkipRow                        :: "OfxParamPageSkipRow"
kOfxParamPageSkipColumn                     :: "OfxParamPageSkipColumn"
kOfxParamPropInteractV1                     :: "OfxParamPropInteractV1"
kOfxParamPropInteractSize                   :: "OfxParamPropInteractSize"
kOfxParamPropInteractSizeAspect             :: "OfxParamPropInteractSizeAspect"
kOfxParamPropInteractMinimumSize            :: "OfxParamPropInteractMinimumSize"
kOfxParamPropInteractPreferedSize           :: "OfxParamPropInteractPreferedSize"
kOfxParamPropType                           :: "OfxParamPropType"
kOfxParamPropAnimates                       :: "OfxParamPropAnimates"
kOfxParamPropCanUndo                        :: "OfxParamPropCanUndo"
kOfxPropParamSetNeedsSyncing                :: "OfxPropParamSetNeedsSyncing"
kOfxParamPropIsAnimating                    :: "OfxParamPropIsAnimating"
kOfxParamPropPluginMayWrite                 :: "OfxParamPropPluginMayWrite"
kOfxParamPropPersistant                     :: "OfxParamPropPersistant"
kOfxParamPropEvaluateOnChange               :: "OfxParamPropEvaluateOnChange"
kOfxParamPropSecret                         :: "OfxParamPropSecret"
kOfxParamPropScriptName                     :: "OfxParamPropScriptName"
kOfxParamPropCacheInvalidation              :: "OfxParamPropCacheInvalidation"
kOfxParamInvalidateValueChange              :: "OfxParamInvalidateValueChange"
kOfxParamInvalidateValueChangeToEnd         :: "OfxParamInvalidateValueChangeToEnd"
kOfxParamInvalidateAll                      :: "OfxParamInvalidateAll"
kOfxParamPropHint                           :: "OfxParamPropHint"
kOfxParamPropDefault                        :: "OfxParamPropDefault"
kOfxParamPropDoubleType                     :: "OfxParamPropDoubleType"
kOfxParamDoubleTypePlain                    :: "OfxParamDoubleTypePlain"
kOfxParamDoubleTypeScale                    :: "OfxParamDoubleTypeScale"
kOfxParamDoubleTypeAngle                    :: "OfxParamDoubleTypeAngle"
kOfxParamDoubleTypeTime                     :: "OfxParamDoubleTypeTime"
kOfxParamDoubleTypeAbsoluteTime             :: "OfxParamDoubleTypeAbsoluteTime"
kOfxParamDoubleTypeX                        :: "OfxParamDoubleTypeX"
kOfxParamDoubleTypeY                        :: "OfxParamDoubleTypeY"
kOfxParamDoubleTypeXAbsolute                :: "OfxParamDoubleTypeXAbsolute"
kOfxParamDoubleTypeYAbsolute                :: "OfxParamDoubleTypeYAbsolute"
kOfxParamDoubleTypeXY                       :: "OfxParamDoubleTypeXY"
kOfxParamDoubleTypeXYAbsolute               :: "OfxParamDoubleTypeXYAbsolute"
kOfxParamPropDefaultCoordinateSystem        :: "OfxParamPropDefaultCoordinateSystem"
kOfxParamCoordinatesCanonical               :: "OfxParamCoordinatesCanonical"
kOfxParamCoordinatesNormalised              :: "OfxParamCoordinatesNormalised"
kOfxParamPropHasHostOverlayHandle           :: "OfxParamPropHasHostOverlayHandle"
kOfxParamPropUseHostOverlayHandle           :: "kOfxParamPropUseHostOverlayHandle"
kOfxParamPropShowTimeMarker                 :: "OfxParamPropShowTimeMarker"
kOfxPluginPropParamPageOrder                :: "OfxPluginPropParamPageOrder"
kOfxParamPropPageChild                      :: "OfxParamPropPageChild"
kOfxParamPropParent                         :: "OfxParamPropParent"
kOfxParamPropGroupOpen                      :: "OfxParamPropGroupOpen"
kOfxParamPropEnabled                        :: "OfxParamPropEnabled"
kOfxParamPropDataPtr                        :: "OfxParamPropDataPtr"
kOfxParamPropChoiceOption                   :: "OfxParamPropChoiceOption"
kOfxParamPropChoiceOrder                    :: "OfxParamPropChoiceOrder"
kOfxParamPropChoiceEnum                     :: "OfxParamPropChoiceEnum"
kOfxParamHostPropSupportsStrChoiceAnimation :: "OfxParamHostPropSupportsStrChoiceAnimation"
kOfxParamHostPropSupportsStrChoice          :: "OfxParamHostPropSupportsStrChoice"
kOfxParamPropMin                            :: "OfxParamPropMin"
kOfxParamPropMax                            :: "OfxParamPropMax"
kOfxParamPropDisplayMin                     :: "OfxParamPropDisplayMin"
kOfxParamPropDisplayMax                     :: "OfxParamPropDisplayMax"
kOfxParamPropIncrement                      :: "OfxParamPropIncrement"
kOfxParamPropDigits                         :: "OfxParamPropDigits"
kOfxParamPropDimensionLabel                 :: "OfxParamPropDimensionLabel"
kOfxParamPropIsAutoKeying                   :: "OfxParamPropIsAutoKeying"
kOfxParamPropCustomInterpCallbackV1         :: "OfxParamPropCustomCallbackV1"
kOfxParamPropStringMode                     :: "OfxParamPropStringMode"
kOfxParamPropStringFilePathExists           :: "OfxParamPropStringFilePathExists"
kOfxParamStringIsSingleLine                 :: "OfxParamStringIsSingleLine"
kOfxParamStringIsMultiLine                  :: "OfxParamStringIsMultiLine"
kOfxParamStringIsFilePath                   :: "OfxParamStringIsFilePath"
kOfxParamStringIsDirectoryPath              :: "OfxParamStringIsDirectoryPath"
kOfxParamStringIsLabel                      :: "OfxParamStringIsLabel"
kOfxParamStringIsRichTextFormat             :: "OfxParamStringIsRichTextFormat"
kOfxParamPropCustomValue                    :: "OfxParamPropCustomValue"
kOfxParamPropInterpolationTime              :: "OfxParamPropInterpolationTime"
kOfxParamPropInterpolationAmount            :: "OfxParamPropInterpolationAmount"
