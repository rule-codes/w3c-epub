import Testing
import W3C_CSS
import W3C_CSS_Values
import W3C_EPUB

@testable import W3C_EPUB_Fixed_Layouts

@Suite
struct `Viewport Tests` {
    @Test
    func `a viewport writes its whole pixel size as meta content`() {
        #expect(W3C.EPUB.FixedLayouts.Viewport(width: 375, height: 667).metaContent == "width=375, height=667")
    }
}
