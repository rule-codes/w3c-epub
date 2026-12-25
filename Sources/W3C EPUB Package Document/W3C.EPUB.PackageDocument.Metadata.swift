#if PackageDocument
    public import IETF_BCP_47
    public import ISO_8601_1
    import Product_Macro
    public import W3C_EPUB

    extension W3C.EPUB.PackageDocument {

        @Memberwise
        @frozen public struct Metadata: Hashable {

            public var identifier: String

            public var title: String

            public var language: IETF.BCP.`47`.Tag

            public var creators: [String] = []

            public var contributors: [String] = []

            public var publisher: String?

            public var date: ISO.`8601`.`1`.CalendarDate.Reduced?

            public var description: String?

            public var subjects: [String] = []

            public var modified: ISO.`8601`.`1`.DateTime?
        }
    }
#endif
