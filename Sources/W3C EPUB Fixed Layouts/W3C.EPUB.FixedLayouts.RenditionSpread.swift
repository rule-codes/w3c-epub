public import W3C_EPUB

extension W3C.EPUB.FixedLayouts {

    @frozen public enum RenditionSpread: String, Sendable, Hashable, CaseIterable {

        case auto

        case none

        case landscape

        case both
    }
}
