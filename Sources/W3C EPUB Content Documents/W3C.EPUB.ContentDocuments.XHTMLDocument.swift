#if IETFBCP47
    public import IETF_BCP_47
    public import ISO_21320
    public import W3C_EPUB

    extension W3C.EPUB.ContentDocuments {

        @frozen public struct XHTMLDocument: Sendable, Hashable {

            public var filename: ISO.`21320`.Name

            public var title: String?

            public var language: IETF.BCP.`47`.Tag?

            public var isScripted: Bool

            public init(
                filename: ISO.`21320`.Name,
                title: String? = nil,
                language: IETF.BCP.`47`.Tag? = nil,
                isScripted: Bool = false
            ) {
                self.filename = filename
                self.title = title
                self.language = language
                self.isScripted = isScripted
            }
        }
    }
#endif
