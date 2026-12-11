#if PackageDocument
    public import IETF_RFC_3987
    public import IETF_RFC_9110
    public import W3C_EPUB

    extension W3C.EPUB.PackageDocument.Manifest {

        @frozen public struct Item: Sendable, Hashable, Identifiable {

            public var id: String

            public var href: IETF.RFC.`3987`.IRI.Reference

            public var mediaType: IETF.RFC.`9110`.MediaType

            public var properties: Set<String>

            public var fallback: String?

            public init(
                id: String,
                href: IETF.RFC.`3987`.IRI.Reference,
                mediaType: IETF.RFC.`9110`.MediaType,
                properties: Set<String> = [],
                fallback: String? = nil
            ) {
                self.id = id
                self.href = href
                self.mediaType = mediaType
                self.properties = properties
                self.fallback = fallback
            }
        }
    }
#endif
