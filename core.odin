package ofx

import "core:c"

/*
	Odin bindings for the OpenFX C plug-in API, exposed as package `ofx`.

	Import the package from a plugin with `import "ofx"` and reference its
	declarations as `ofx.OfxHost`, `ofx.kOfxActionDescribe`, and so on.

	OpenFX has no runtime library to link against: a host loads a plugin binary
	and exchanges suite function tables through `OfxHost.fetchSuite`. The types
	and constants below mirror the public headers installed under
	`/usr/include/openfx` (OpenFX 1.5).

	Plugin binaries export `OfxGetNumberOfPlugins`, `OfxGetPlugin`, and
	optionally `OfxSetHost`; those entry points are implemented by the plugin,
	so they are intentionally not declared here as foreign functions.

	Field order and C types are chosen to match the C ABI exactly. Use
	`OfxPluginEntryPoint` for a plugin's `mainEntry` callback.

	Discrete integer sets are typed Odin enums (`OfxStatus`, `OfxKeySym`,
	and the draw-suite enums). Property names, action names, and other
	string-valued header constants stay top-level string constants, because
	the C API passes them as `cstring`s. The original `kOfx*` names are kept
	as aliases for enum members so code can still be read alongside the OFX
	headers and documentation.
*/

// -----------------------------------------------------------------------------
// Core API (ofxCore.h)
// -----------------------------------------------------------------------------

OfxPropertySetStruct :: struct {}
OfxPropertySetHandle :: ^OfxPropertySetStruct

// Status codes returned by plug-ins and host suites.
// The `kOfxStat*` constants below are C-style aliases for these members.
OfxStatus :: enum c.int {
	OK                    = 0,
	Failed                = 1,
	ErrFatal              = 2,
	ErrUnknown            = 3,
	ErrMissingHostFeature = 4,
	ErrUnsupported        = 5,
	ErrExists             = 6,
	ErrFormat             = 7,
	ErrMemory             = 8,
	ErrBadHandle          = 9,
	ErrBadIndex           = 10,
	ErrValue              = 11,
	ReplyYes              = 12,
	ReplyNo               = 13,
	ReplyDefault          = 14,
	ErrImageFormat        = 1000,
	GPUOutOfMemory        = 1001,
	GLOutOfMemory         = 1001,
	GPURenderFailed       = 1002,
	GLRenderFailed        = 1002,
}

OfxHost :: struct {
	host:       OfxPropertySetHandle,
	fetchSuite: proc "c" (host: OfxPropertySetHandle, suiteName: cstring, suiteVersion: c.int) -> rawptr,
}

OfxPluginEntryPoint :: proc "c" (
	action: cstring,
	handle: rawptr,
	inArgs: OfxPropertySetHandle,
	outArgs: OfxPropertySetHandle,
) -> OfxStatus

OfxPlugin :: struct {
	pluginApi:          cstring,
	apiVersion:         c.int,
	pluginIdentifier:   cstring,
	pluginVersionMajor: c.uint,
	pluginVersionMinor: c.uint,
	setHost:            proc "c" (host: ^OfxHost),
	mainEntry:          OfxPluginEntryPoint,
}

// Signatures of the entry points exported by a plugin binary. Implement these
// in the plugin with @(export) or @(export, link_name="OfxGetPlugin").
OfxGetPluginProc :: proc "c" (nth: c.int) -> ^OfxPlugin
OfxGetNumberOfPluginsProc :: proc "c" () -> c.int
OfxSetHostProc :: proc "c" (host: ^OfxHost) -> OfxStatus

OfxTime :: c.double

OfxRangeI :: struct {
	min, max: c.int,
}

OfxRangeD :: struct {
	min, max: c.double,
}

OfxPointI :: struct {
	x, y: c.int,
}

OfxPointD :: struct {
	x, y: c.double,
}

OfxRectI :: struct {
	x1, y1, x2, y2: c.int,
}

OfxRectD :: struct {
	x1, y1, x2, y2: c.double,
}


// ofxCore.h
kOfxActionLoad                 :: "OfxActionLoad"
kOfxActionDescribe             :: "OfxActionDescribe"
kOfxActionUnload               :: "OfxActionUnload"
kOfxActionPurgeCaches          :: "OfxActionPurgeCaches"
kOfxActionSyncPrivateData      :: "OfxActionSyncPrivateData"
kOfxActionCreateInstance       :: "OfxActionCreateInstance"
kOfxActionDestroyInstance      :: "OfxActionDestroyInstance"
kOfxActionInstanceChanged      :: "OfxActionInstanceChanged"
kOfxActionBeginInstanceChanged :: "OfxActionBeginInstanceChanged"
kOfxActionEndInstanceChanged   :: "OfxActionEndInstanceChanged"
kOfxActionBeginInstanceEdit    :: "OfxActionBeginInstanceEdit"
kOfxActionEndInstanceEdit      :: "OfxActionEndInstanceEdit"
kOfxPropAPIVersion             :: "OfxPropAPIVersion"
kOfxPropTime                   :: "OfxPropTime"
kOfxPropIsInteractive          :: "OfxPropIsInteractive"
kOfxPluginPropFilePath         :: "OfxPluginPropFilePath"
kOfxPropInstanceData           :: "OfxPropInstanceData"
kOfxPropType                   :: "OfxPropType"
kOfxPropName                   :: "OfxPropName"
kOfxPropVersion                :: "OfxPropVersion"
kOfxPropVersionLabel           :: "OfxPropVersionLabel"
kOfxPropPluginDescription      :: "OfxPropPluginDescription"
kOfxPropLabel                  :: "OfxPropLabel"
kOfxPropIcon                   :: "OfxPropIcon"
kOfxPropShortLabel             :: "OfxPropShortLabel"
kOfxPropLongLabel              :: "OfxPropLongLabel"
kOfxPropChangeReason           :: "OfxPropChangeReason"
kOfxPropEffectInstance         :: "OfxPropEffectInstance"
kOfxPropHostOSHandle           :: "OfxPropHostOSHandle"
kOfxChangeUserEdited           :: "OfxChangeUserEdited"
kOfxChangePluginEdited         :: "OfxChangePluginEdited"
kOfxChangeTime                 :: "OfxChangeTime"
kOfxFlagInfiniteMax            :: 0x7fffffff
kOfxFlagInfiniteMin            :: -0x80000000
kOfxBitDepthNone               :: "OfxBitDepthNone"
kOfxBitDepthByte               :: "OfxBitDepthByte"
kOfxBitDepthShort              :: "OfxBitDepthShort"
kOfxBitDepthHalf               :: "OfxBitDepthHalf"
kOfxBitDepthFloat              :: "OfxBitDepthFloat"
kOfxStatOK                    :: OfxStatus.OK
kOfxStatFailed                :: OfxStatus.Failed
kOfxStatErrFatal              :: OfxStatus.ErrFatal
kOfxStatErrUnknown            :: OfxStatus.ErrUnknown
kOfxStatErrMissingHostFeature :: OfxStatus.ErrMissingHostFeature
kOfxStatErrUnsupported        :: OfxStatus.ErrUnsupported
kOfxStatErrExists             :: OfxStatus.ErrExists
kOfxStatErrFormat             :: OfxStatus.ErrFormat
kOfxStatErrMemory             :: OfxStatus.ErrMemory
kOfxStatErrBadHandle          :: OfxStatus.ErrBadHandle
kOfxStatErrBadIndex           :: OfxStatus.ErrBadIndex
kOfxStatErrValue              :: OfxStatus.ErrValue
kOfxStatReplyYes              :: OfxStatus.ReplyYes
kOfxStatReplyNo               :: OfxStatus.ReplyNo
kOfxStatReplyDefault          :: OfxStatus.ReplyDefault
