#if PackageDocument
    public import IETF_RFC_3987
    public import IETF_RFC_9110
    import Product_Macro
    public import W3C_EPUB

    extension W3C.EPUB.PackageDocument.Manifest {

        @Memberwise
        @frozen public struct Item: Hashable, Identifiable {

            public var id: String

            public var href: IETF.RFC.`3987`.IRI.Reference

            public var mediaType: IETF.RFC.`9110`.MediaType

            public var properties: Set<String> = []

            public var fallback: String?
        }
    }
#endif
