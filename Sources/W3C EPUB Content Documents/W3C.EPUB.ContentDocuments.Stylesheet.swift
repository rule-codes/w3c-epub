#if IETFBCP47
    public import ISO_21320_1
    public import W3C_EPUB

    extension W3C.EPUB.ContentDocuments {

        @frozen public struct Stylesheet: Hashable {

            public var filename: ISO.`21320`.`1`.Name

            public init(filename: ISO.`21320`.`1`.Name) {
                self.filename = filename
            }
        }
    }
#endif
