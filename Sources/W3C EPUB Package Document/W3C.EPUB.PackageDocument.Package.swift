#if PackageDocument
    import Product_Macro
    public import W3C_EPUB

    extension W3C.EPUB.PackageDocument {

        @Memberwise
        @frozen public struct Package: Hashable {

            public var uniqueIdentifier: String

            public var version: W3C.EPUB.Version = .v3_3

            public var metadata: Metadata

            public var manifest: Manifest

            public var spine: Spine
        }
    }
#endif
