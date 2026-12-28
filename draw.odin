package ofx

import "core:c"

// -----------------------------------------------------------------------------
// Draw suite (ofxDrawSuite.h)
// -----------------------------------------------------------------------------

OfxDrawContext :: struct {}
OfxDrawContextHandle :: ^OfxDrawContext

OfxStandardColour :: enum c.int {
	OverlayBackground,
	OverlayActive,
	OverlaySelected,
	OverlayDeselected,
	OverlayMarqueeFG,
	OverlayMarqueeBG,
	OverlayText,
}

kOfxStandardColourOverlayBackground :: OfxStandardColour.OverlayBackground
kOfxStandardColourOverlayActive     :: OfxStandardColour.OverlayActive
kOfxStandardColourOverlaySelected   :: OfxStandardColour.OverlaySelected
kOfxStandardColourOverlayDeselected :: OfxStandardColour.OverlayDeselected
kOfxStandardColourOverlayMarqueeFG  :: OfxStandardColour.OverlayMarqueeFG
kOfxStandardColourOverlayMarqueeBG  :: OfxStandardColour.OverlayMarqueeBG
kOfxStandardColourOverlayText       :: OfxStandardColour.OverlayText

OfxDrawLineStipplePattern :: enum c.int {
	Solid,
	Dot,
	Dash,
	AltDash,
	DotDash,
}

kOfxDrawLineStipplePatternSolid   :: OfxDrawLineStipplePattern.Solid
kOfxDrawLineStipplePatternDot     :: OfxDrawLineStipplePattern.Dot
kOfxDrawLineStipplePatternDash    :: OfxDrawLineStipplePattern.Dash
kOfxDrawLineStipplePatternAltDash :: OfxDrawLineStipplePattern.AltDash
kOfxDrawLineStipplePatternDotDash :: OfxDrawLineStipplePattern.DotDash

OfxDrawPrimitive :: enum c.int {
	Lines,
	LineStrip,
	LineLoop,
	Rectangle,
	Polygon,
	Ellipse,
}

kOfxDrawPrimitiveLines     :: OfxDrawPrimitive.Lines
kOfxDrawPrimitiveLineStrip :: OfxDrawPrimitive.LineStrip
kOfxDrawPrimitiveLineLoop  :: OfxDrawPrimitive.LineLoop
kOfxDrawPrimitiveRectangle :: OfxDrawPrimitive.Rectangle
kOfxDrawPrimitivePolygon   :: OfxDrawPrimitive.Polygon
kOfxDrawPrimitiveEllipse   :: OfxDrawPrimitive.Ellipse

OfxDrawTextAlignment :: enum c.int {
	Left     = 0x0001,
	Right    = 0x0002,
	Top      = 0x0004,
	Bottom   = 0x0008,
	Baseline = 0x0010,
	CenterH  = 0x0001 | 0x0002,
	CenterV  = 0x0004 | 0x0010,
}

kOfxDrawTextAlignmentLeft     :: OfxDrawTextAlignment.Left
kOfxDrawTextAlignmentRight    :: OfxDrawTextAlignment.Right
kOfxDrawTextAlignmentTop      :: OfxDrawTextAlignment.Top
kOfxDrawTextAlignmentBottom   :: OfxDrawTextAlignment.Bottom
kOfxDrawTextAlignmentBaseline :: OfxDrawTextAlignment.Baseline
kOfxDrawTextAlignmentCenterH  :: OfxDrawTextAlignment.CenterH
kOfxDrawTextAlignmentCenterV  :: OfxDrawTextAlignment.CenterV

OfxDrawSuiteV1 :: struct {
	getColour:      proc "c" (ctx: OfxDrawContextHandle, std_colour: OfxStandardColour, colour: ^OfxRGBAColourF) -> OfxStatus,
	setColour:      proc "c" (ctx: OfxDrawContextHandle, colour: ^OfxRGBAColourF) -> OfxStatus,
	setLineWidth:   proc "c" (ctx: OfxDrawContextHandle, width: c.float) -> OfxStatus,
	setLineStipple: proc "c" (ctx: OfxDrawContextHandle, pattern: OfxDrawLineStipplePattern) -> OfxStatus,
	draw:           proc "c" (ctx: OfxDrawContextHandle, primitive: OfxDrawPrimitive, points: ^OfxPointD, point_count: c.int) -> OfxStatus,
	drawText:       proc "c" (ctx: OfxDrawContextHandle, text: cstring, pos: ^OfxPointD, alignment: OfxDrawTextAlignment) -> OfxStatus,
}

// ofxDrawSuite.h
kOfxDrawSuite               :: "OfxDrawSuite"
kOfxInteractPropDrawContext :: "OfxInteractPropDrawContext"
