public import W3C_EPUB

extension W3C.EPUB.FixedLayouts {

    @frozen public enum RenditionOrientation: String, Sendable, Hashable, CaseIterable {

        case auto

        case landscape

        case portrait
    }
}
