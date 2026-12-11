public import W3C_EPUB

extension W3C.EPUB.Publications {

    @frozen public enum ConformanceLevel: String, Sendable, Hashable, CaseIterable {

        case conforming

        case optimized
    }
}
