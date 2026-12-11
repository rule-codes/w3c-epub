#if IETFRFC3987
    public import W3C_EPUB

    extension W3C.EPUB.NavigationDocument {

        @frozen public struct NavigationList: Sendable, Hashable {

            public var type: NavigationType

            public var heading: String?

            public var items: [NavigationItem]

            public init(
                type: NavigationType,
                heading: String? = nil,
                items: [NavigationItem] = []
            ) {
                self.type = type
                self.heading = heading
                self.items = items
            }
        }
    }
#endif
