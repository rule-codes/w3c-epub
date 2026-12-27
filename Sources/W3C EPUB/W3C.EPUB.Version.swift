public import W3C

extension W3C.EPUB {

    @frozen public struct Version: Hashable, Comparable {
        public let major: UInt
        public let minor: UInt
        public let patch: UInt

        public init(major: UInt, minor: UInt) {
            self.init(major: major, minor: minor, patch: 0)
        }

        init(major: UInt, minor: UInt, patch: UInt) {
            self.major = major
            self.minor = minor
            self.patch = patch
        }
    }
}

extension W3C.EPUB.Version {

    public static let v3_3 = W3C.EPUB.Version(major: 3, minor: 3)

    public static let v3_2 = W3C.EPUB.Version(major: 3, minor: 2)

    public static let v3_0 = W3C.EPUB.Version(major: 3, minor: 0)

    public static let v2_0_1 = W3C.EPUB.Version(major: 2, minor: 0, patch: 1)

    public static func < (lhs: W3C.EPUB.Version, rhs: W3C.EPUB.Version) -> Bool {
        (lhs.major, lhs.minor, lhs.patch) < (rhs.major, rhs.minor, rhs.patch)
    }
}

extension W3C.EPUB.Version: CustomStringConvertible {
    public var description: String {
        patch == 0 ? "\(major).\(minor)" : "\(major).\(minor).\(patch)"
    }
}
