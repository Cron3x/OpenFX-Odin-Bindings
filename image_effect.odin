package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Image effect suite (ofxImageEffect.h)
// -----------------------------------------------------------------------------

OfxImageEffectStruct :: struct {}
OfxImageEffectHandle :: ^OfxImageEffectStruct

OfxImageClipStruct :: struct {}
OfxImageClipHandle :: ^OfxImageClipStruct

OfxImageMemoryStruct :: struct {}
OfxImageMemoryHandle :: ^OfxImageMemoryStruct

OfxImageEffectSuiteV1 :: struct {
	getPropertySet:             proc "c" (imageEffect: OfxImageEffectHandle, propHandle: ^OfxPropertySetHandle) -> OfxStatus,
	getParamSet:                proc "c" (imageEffect: OfxImageEffectHandle, paramSet: ^OfxParamSetHandle) -> OfxStatus,
	clipDefine:                 proc "c" (imageEffect: OfxImageEffectHandle, name: cstring, propertySet: ^OfxPropertySetHandle) -> OfxStatus,
	clipGetHandle:              proc "c" (imageEffect: OfxImageEffectHandle, name: cstring, clip: ^OfxImageClipHandle, propertySet: ^OfxPropertySetHandle) -> OfxStatus,
	clipGetPropertySet:         proc "c" (clip: OfxImageClipHandle, propHandle: ^OfxPropertySetHandle) -> OfxStatus,
	clipGetImage:               proc "c" (clip: OfxImageClipHandle, time: OfxTime, region: ^OfxRectD, imageHandle: ^OfxPropertySetHandle) -> OfxStatus,
	clipReleaseImage:           proc "c" (imageHandle: OfxPropertySetHandle) -> OfxStatus,
	clipGetRegionOfDefinition:  proc "c" (clip: OfxImageClipHandle, time: OfxTime, bounds: ^OfxRectD) -> OfxStatus,
	abort:                      proc "c" (imageEffect: OfxImageEffectHandle) -> c.int,
	imageMemoryAlloc:           proc "c" (instanceHandle: OfxImageEffectHandle, nBytes: c.size_t, memoryHandle: ^OfxImageMemoryHandle) -> OfxStatus,
	imageMemoryFree:            proc "c" (memoryHandle: OfxImageMemoryHandle) -> OfxStatus,
	imageMemoryLock:            proc "c" (memoryHandle: OfxImageMemoryHandle, returnedPtr: ^rawptr) -> OfxStatus,
	imageMemoryUnlock:          proc "c" (memoryHandle: OfxImageMemoryHandle) -> OfxStatus,
}

// ofxImageEffect.h
kOfxImageEffectPluginApi                        :: "OfxImageEffectPluginAPI"
kOfxImageEffectPluginApiVersion                 :: 1
kOfxImageComponentNone                          :: "OfxImageComponentNone"
kOfxImageComponentRGBA                          :: "OfxImageComponentRGBA"
kOfxImageComponentRGB                           :: "OfxImageComponentRGB"
kOfxImageComponentAlpha                         :: "OfxImageComponentAlpha"
kOfxImageEffectContextGenerator                 :: "OfxImageEffectContextGenerator"
kOfxImageEffectContextFilter                    :: "OfxImageEffectContextFilter"
kOfxImageEffectContextTransition                :: "OfxImageEffectContextTransition"
kOfxImageEffectContextPaint                     :: "OfxImageEffectContextPaint"
kOfxImageEffectContextGeneral                   :: "OfxImageEffectContextGeneral"
kOfxImageEffectContextRetimer                   :: "OfxImageEffectContextRetimer"
kOfxTypeImageEffectHost                         :: "OfxTypeImageEffectHost"
kOfxTypeImageEffect                             :: "OfxTypeImageEffect"
kOfxTypeImageEffectInstance                     :: "OfxTypeImageEffectInstance"
kOfxTypeClip                                    :: "OfxTypeClip"
kOfxTypeImage                                   :: "OfxTypeImage"
kOfxImageEffectActionGetRegionOfDefinition      :: "OfxImageEffectActionGetRegionOfDefinition"
kOfxImageEffectActionGetRegionsOfInterest       :: "OfxImageEffectActionGetRegionsOfInterest"
kOfxImageEffectActionGetTimeDomain              :: "OfxImageEffectActionGetTimeDomain"
kOfxImageEffectActionGetFramesNeeded            :: "OfxImageEffectActionGetFramesNeeded"
kOfxImageEffectActionGetClipPreferences         :: "OfxImageEffectActionGetClipPreferences"
kOfxImageEffectActionIsIdentity                 :: "OfxImageEffectActionIsIdentity"
kOfxImageEffectActionRender                     :: "OfxImageEffectActionRender"
kOfxImageEffectActionBeginSequenceRender        :: "OfxImageEffectActionBeginSequenceRender"
kOfxImageEffectActionEndSequenceRender          :: "OfxImageEffectActionEndSequenceRender"
kOfxImageEffectActionDescribeInContext          :: "OfxImageEffectActionDescribeInContext"
kOfxImageEffectPropSupportedContexts            :: "OfxImageEffectPropSupportedContexts"
kOfxImageEffectPropPluginHandle                 :: "OfxImageEffectPropPluginHandle"
kOfxImageEffectHostPropIsBackground             :: "OfxImageEffectHostPropIsBackground"
kOfxImageEffectPluginPropSingleInstance         :: "OfxImageEffectPluginPropSingleInstance"
kOfxImageEffectPluginRenderThreadSafety         :: "OfxImageEffectPluginRenderThreadSafety"
kOfxImageEffectRenderUnsafe                     :: "OfxImageEffectRenderUnsafe"
kOfxImageEffectRenderInstanceSafe               :: "OfxImageEffectRenderInstanceSafe"
kOfxImageEffectRenderFullySafe                  :: "OfxImageEffectRenderFullySafe"
kOfxImageEffectPluginPropHostFrameThreading     :: "OfxImageEffectPluginPropHostFrameThreading"
kOfxImageEffectPropSupportsMultipleClipDepths   :: "OfxImageEffectPropMultipleClipDepths"
kOfxImageEffectPropSupportsMultipleClipPARs     :: "OfxImageEffectPropSupportsMultipleClipPARs"
kOfxImageEffectPropClipPreferencesSlaveParam    :: "OfxImageEffectPropClipPreferencesSlaveParam"
kOfxImageEffectPropSetableFrameRate             :: "OfxImageEffectPropSetableFrameRate"
kOfxImageEffectPropSetableFielding              :: "OfxImageEffectPropSetableFielding"
kOfxImageEffectInstancePropSequentialRender     :: "OfxImageEffectInstancePropSequentialRender"
kOfxImageEffectPropSequentialRenderStatus       :: "OfxImageEffectPropSequentialRenderStatus"
kOfxHostNativeOriginBottomLeft                  :: "kOfxImageEffectHostPropNativeOriginBottomLeft"
kOfxHostNativeOriginTopLeft                     :: "kOfxImageEffectHostPropNativeOriginTopLeft"
kOfxHostNativeOriginCenter                      :: "kOfxImageEffectHostPropNativeOriginCenter"
kOfxImageEffectHostPropNativeOrigin             :: "OfxImageEffectHostPropNativeOrigin"
kOfxImageEffectPropInteractiveRenderStatus      :: "OfxImageEffectPropInteractiveRenderStatus"
kOfxImageEffectPluginPropGrouping               :: "OfxImageEffectPluginPropGrouping"
kOfxImageEffectPropSupportsOverlays             :: "OfxImageEffectPropSupportsOverlays"
kOfxImageEffectPluginPropOverlayInteractV1      :: "OfxImageEffectPluginPropOverlayInteractV1"
kOfxImageEffectPluginPropOverlayInteractV2      :: "OfxImageEffectPluginPropOverlayInteractV2"
kOfxImageEffectPropSupportsMultiResolution      :: "OfxImageEffectPropSupportsMultiResolution"
kOfxImageEffectPropSupportsTiles                :: "OfxImageEffectPropSupportsTiles"
kOfxImageEffectPropTemporalClipAccess           :: "OfxImageEffectPropTemporalClipAccess"
kOfxImageEffectPropContext                      :: "OfxImageEffectPropContext"
kOfxImageEffectPropPixelDepth                   :: "OfxImageEffectPropPixelDepth"
kOfxImageEffectPropComponents                   :: "OfxImageEffectPropComponents"
kOfxImagePropUniqueIdentifier                   :: "OfxImagePropUniqueIdentifier"
kOfxImageClipPropContinuousSamples              :: "OfxImageClipPropContinuousSamples"
kOfxImageClipPropUnmappedPixelDepth             :: "OfxImageClipPropUnmappedPixelDepth"
kOfxImageClipPropUnmappedComponents             :: "OfxImageClipPropUnmappedComponents"
kOfxImageEffectPropPreMultiplication            :: "OfxImageEffectPropPreMultiplication"
kOfxImageOpaque                                 :: "OfxImageOpaque"
kOfxImagePreMultiplied                          :: "OfxImageAlphaPremultiplied"
kOfxImageUnPreMultiplied                        :: "OfxImageAlphaUnPremultiplied"
kOfxImageEffectPropSupportedPixelDepths         :: "OfxImageEffectPropSupportedPixelDepths"
kOfxImageEffectPropSupportedComponents          :: "OfxImageEffectPropSupportedComponents"
kOfxImageClipPropOptional                       :: "OfxImageClipPropOptional"
kOfxImageClipPropIsMask                         :: "OfxImageClipPropIsMask"
kOfxImagePropPixelAspectRatio                   :: "OfxImagePropPixelAspectRatio"
kOfxImageEffectPropFrameRate                    :: "OfxImageEffectPropFrameRate"
kOfxImageEffectPropUnmappedFrameRate            :: "OfxImageEffectPropUnmappedFrameRate"
kOfxImageEffectPropFrameStep                    :: "OfxImageEffectPropFrameStep"
kOfxImageEffectPropFrameRange                   :: "OfxImageEffectPropFrameRange"
kOfxImageEffectPropUnmappedFrameRange           :: "OfxImageEffectPropUnmappedFrameRange"
kOfxImageClipPropConnected                      :: "OfxImageClipPropConnected"
kOfxImageEffectFrameVarying                     :: "OfxImageEffectFrameVarying"
kOfxImageEffectPropRenderScale                  :: "OfxImageEffectPropRenderScale"
kOfxImageEffectPropRenderQualityDraft           :: "OfxImageEffectPropRenderQualityDraft"
kOfxImageEffectPropNoSpatialAwareness           :: "OfxImageEffectPropNoSpatialAwareness"
kOfxImageEffectPropThumbnailRender              :: "OfxImageEffectPropThumbnailRender"
kOfxImageEffectPropProjectExtent                :: "OfxImageEffectPropProjectExtent"
kOfxImageEffectPropProjectSize                  :: "OfxImageEffectPropProjectSize"
kOfxImageEffectPropProjectOffset                :: "OfxImageEffectPropProjectOffset"
kOfxImageEffectPropProjectPixelAspectRatio      :: "OfxImageEffectPropPixelAspectRatio"
kOfxImageEffectInstancePropEffectDuration       :: "OfxImageEffectInstancePropEffectDuration"
kOfxImageClipPropFieldOrder                     :: "OfxImageClipPropFieldOrder"
kOfxImagePropData                               :: "OfxImagePropData"
kOfxImagePropBounds                             :: "OfxImagePropBounds"
kOfxImagePropRegionOfDefinition                 :: "OfxImagePropRegionOfDefinition"
kOfxImagePropRowBytes                           :: "OfxImagePropRowBytes"
kOfxImagePropField                              :: "OfxImagePropField"
kOfxImageEffectPluginPropFieldRenderTwiceAlways :: "OfxImageEffectPluginPropFieldRenderTwiceAlways"
kOfxImageClipPropFieldExtraction                :: "OfxImageClipPropFieldExtraction"
kOfxImageEffectPropFieldToRender                :: "OfxImageEffectPropFieldToRender"
kOfxImageEffectPropRegionOfDefinition           :: "OfxImageEffectPropRegionOfDefinition"
kOfxImageEffectPropRegionOfInterest             :: "OfxImageEffectPropRegionOfInterest"
kOfxImageEffectPropRenderWindow                 :: "OfxImageEffectPropRenderWindow"
kOfxImageFieldNone                              :: "OfxFieldNone"
kOfxImageFieldLower                             :: "OfxFieldLower"
kOfxImageFieldUpper                             :: "OfxFieldUpper"
kOfxImageFieldBoth                              :: "OfxFieldBoth"
kOfxImageFieldSingle                            :: "OfxFieldSingle"
kOfxImageFieldDoubled                           :: "OfxFieldDoubled"
kOfxImageEffectOutputClipName                   :: "Output"
kOfxImageEffectSimpleSourceClipName             :: "Source"
kOfxImageEffectTransitionSourceFromClipName     :: "SourceFrom"
kOfxImageEffectTransitionSourceToClipName       :: "SourceTo"
kOfxImageEffectTransitionParamName              :: "Transition"
kOfxImageEffectRetimerParamName                 :: "SourceTime"
kOfxImageEffectSuite                            :: "OfxImageEffectSuite"
kOfxStatErrImageFormat                          :: OfxStatus.ErrImageFormat
