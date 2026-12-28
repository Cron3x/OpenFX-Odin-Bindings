package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Pixel and colour types (ofxPixels.h, ofxOld.h)
// -----------------------------------------------------------------------------

OfxRGBAColourB :: struct {
	r, g, b, a: c.uchar,
}

OfxRGBAColourS :: struct {
	r, g, b, a: c.ushort,
}

OfxRGBAColourF :: struct {
	r, g, b, a: c.float,
}

OfxRGBAColourD :: struct {
	r, g, b, a: c.double,
}

OfxRGBColourB :: struct {
	r, g, b: c.uchar,
}

OfxRGBColourS :: struct {
	r, g, b: c.ushort,
}

OfxRGBColourF :: struct {
	r, g, b: c.float,
}

OfxRGBColourD :: struct {
	r, g, b: c.double,
}

OfxYUVAColourB :: struct {
	y, u, v, a: c.uchar,
}

OfxYUVAColourS :: struct {
	y, u, v, a: c.ushort,
}

OfxYUVAColourF :: struct {
	y, u, v, a: c.float,
}

// Legacy constants (ofxOld.h)

// ofxOld.h
kOfxImageComponentYUVA                  :: "OfxImageComponentYUVA"
kOfxImageEffectPropInAnalysis           :: "OfxImageEffectPropInAnalysis"
kOfxInteractPropViewportSize            :: "OfxInteractPropViewport"
kOfxParamDoubleTypeNormalisedX          :: "OfxParamDoubleTypeNormalisedX"
kOfxParamDoubleTypeNormalisedY          :: "OfxParamDoubleTypeNormalisedY"
kOfxParamDoubleTypeNormalisedXAbsolute  :: "OfxParamDoubleTypeNormalisedXAbsolute"
kOfxParamDoubleTypeNormalisedYAbsolute  :: "OfxParamDoubleTypeNormalisedYAbsolute"
kOfxParamDoubleTypeNormalisedXY         :: "OfxParamDoubleTypeNormalisedXY"
kOfxParamDoubleTypeNormalisedXYAbsolute :: "OfxParamDoubleTypeNormalisedXYAbsolute"
