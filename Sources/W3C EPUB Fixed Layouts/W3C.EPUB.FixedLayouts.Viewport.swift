public import W3C_EPUB

extension W3C.EPUB.FixedLayouts {

    @frozen public struct Viewport: Sendable, Hashable {

        public var width: Double

        public var height: Double

        public init(width: Double, height: Double) {
            precondition(width.isFinite && height.isFinite, "EPUB viewport size must be finite: \(width) × \(height)")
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
        precondition(width.isFinite && height.isFinite, "EPUB viewport size must be finite: \(width) × \(height)")
        var content = "width="
        content.reserveCapacity(48)
        content += Int(width).description
        content += ", height="
        content += Int(height).description
        return content
    }
}
