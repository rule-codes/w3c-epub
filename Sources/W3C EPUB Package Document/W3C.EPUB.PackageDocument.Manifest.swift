#if PackageDocument
    public import W3C_EPUB

    extension W3C.EPUB.PackageDocument {

        @frozen public struct Manifest: Sendable, Hashable {

            public var items: [Item]

            public init(items: [Item] = []) {
                self.items = items
            }
        }
    }
#endif
