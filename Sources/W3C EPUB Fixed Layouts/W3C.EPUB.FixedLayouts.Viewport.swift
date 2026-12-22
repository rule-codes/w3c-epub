public import W3C_CSS
public import W3C_CSS_Values
public import W3C_EPUB

extension W3C.EPUB.FixedLayouts {

    @frozen public struct Viewport: Sendable, Hashable {

        public var width: W3C.CSS.Pixels

        public var height: W3C.CSS.Pixels

        public init(width: W3C.CSS.Pixels, height: W3C.CSS.Pixels) {
            self.width = width
            self.height = height
        }
    }
}

extension W3C.EPUB.FixedLayouts.Viewport {

    public static let kindle = W3C.EPUB.FixedLayouts.Viewport(width: 1024, height: 768)
    public static let ipad = W3C.EPUB.FixedLayouts.Viewport(width: 1024, height: 768)
    public static let ipadRetina = W3C.EPUB.FixedLayouts.Viewport(width: 2048, height: 1536)
    public static let iphone = W3C.EPUB.FixedLayouts.Viewport(width: 375, height: 667)

    public var metaContent: String {
        var text = ""
        text.reserveCapacity(54)
        text += "width="
        text += String(width.count)
        text += ", height="
        text += String(height.count)
        return text
    }
}
