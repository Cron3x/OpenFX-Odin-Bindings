package ofx

import "core:c"

// -----------------------------------------------------------------------------
// GPU render suites (ofxGPURender.h)
// -----------------------------------------------------------------------------

OfxImageEffectOpenGLRenderSuiteV1 :: struct {
	clipLoadTexture: proc "c" (clip: OfxImageClipHandle, time: OfxTime, format: cstring, region: ^OfxRectD, textureHandle: ^OfxPropertySetHandle) -> OfxStatus,
	clipFreeTexture: proc "c" (textureHandle: OfxPropertySetHandle) -> OfxStatus,
	flushResources:  proc "c" () -> OfxStatus,
}

OfxOpenCLProgramSuiteV1 :: struct {
	compileProgram: proc "c" (pszProgramSource: cstring, fOptional: c.int, pResult: rawptr) -> OfxStatus,
}

// ofxGPURender.h
kOfxOpenGLRenderSuite                    :: "OfxImageEffectOpenGLRenderSuite"
kOfxImageEffectPropOpenGLRenderSupported :: "OfxImageEffectPropOpenGLRenderSupported"
kOfxOpenGLPropPixelDepth                 :: "OfxOpenGLPropPixelDepth"
kOfxImageEffectPropOpenGLEnabled         :: "OfxImageEffectPropOpenGLEnabled"
kOfxImageEffectPropOpenGLTextureIndex    :: "OfxImageEffectPropOpenGLTextureIndex"
kOfxImageEffectPropOpenGLTextureTarget   :: "OfxImageEffectPropOpenGLTextureTarget"
kOfxImageEffectPropCPURenderSupported    :: "OfxImageEffectPropCPURenderSupported"
kOfxStatGPUOutOfMemory                   :: OfxStatus.GPUOutOfMemory
kOfxStatGLOutOfMemory                    :: OfxStatus.GLOutOfMemory
kOfxStatGPURenderFailed                  :: OfxStatus.GPURenderFailed
kOfxStatGLRenderFailed                   :: OfxStatus.GLRenderFailed
kOfxActionOpenGLContextAttached          :: "OfxActionOpenGLContextAttached"
kOfxActionOpenGLContextDetached          :: "kOfxActionOpenGLContextDetached"
kOfxImageEffectPropCudaRenderSupported   :: "OfxImageEffectPropCudaRenderSupported"
kOfxImageEffectPropCudaEnabled           :: "OfxImageEffectPropCudaEnabled"
kOfxImageEffectPropCudaStreamSupported   :: "OfxImageEffectPropCudaStreamSupported"
kOfxImageEffectPropCudaStream            :: "OfxImageEffectPropCudaStream"
kOfxImageEffectPropMetalRenderSupported  :: "OfxImageEffectPropMetalRenderSupported"
kOfxImageEffectPropMetalEnabled          :: "OfxImageEffectPropMetalEnabled"
kOfxImageEffectPropMetalCommandQueue     :: "OfxImageEffectPropMetalCommandQueue"
kOfxImageEffectPropOpenCLRenderSupported :: "OfxImageEffectPropOpenCLRenderSupported"
kOfxImageEffectPropOpenCLSupported       :: "OfxImageEffectPropOpenCLSupported"
kOfxImageEffectPropOpenCLEnabled         :: "OfxImageEffectPropOpenCLEnabled"
kOfxImageEffectPropOpenCLCommandQueue    :: "OfxImageEffectPropOpenCLCommandQueue"
kOfxImageEffectPropOpenCLImage           :: "OfxImageEffectPropOpenCLImage"
kOfxOpenCLProgramSuite                   :: "OfxOpenCLProgramSuite"
