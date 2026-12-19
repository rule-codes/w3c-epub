#if IETFBCP47
    public import ISO_21320
    public import W3C_EPUB

    extension W3C.EPUB.ContentDocuments {

        @frozen public struct SVGDocument: Sendable, Hashable {

            public var filename: ISO.`21320`.Name

            public var viewportWidth: Double?

            public var viewportHeight: Double?

            public init(
                filename: ISO.`21320`.Name,
                viewportWidth: Double? = nil,
                viewportHeight: Double? = nil
            ) {
                self.filename = filename
                self.viewportWidth = viewportWidth
                self.viewportHeight = viewportHeight
            }
        }
    }
#endif
