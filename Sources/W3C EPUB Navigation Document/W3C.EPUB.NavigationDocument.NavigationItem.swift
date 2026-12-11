#if IETFRFC3987
    public import IETF_RFC_3987
    public import W3C_EPUB

    extension W3C.EPUB.NavigationDocument {

        @frozen public struct NavigationItem: Sendable, Hashable {

            public var text: String

            public var href: IETF.RFC.`3987`.IRI.Reference?

            public var children: [NavigationItem]

            public init(
                text: String,
                href: IETF.RFC.`3987`.IRI.Reference? = nil,
                children: [NavigationItem] = []
            ) {
                self.text = text
                self.href = href
                self.children = children
            }
        }
    }
#endif
