public import W3C_EPUB

extension W3C.EPUB.FixedLayouts {

    public enum RenditionLayout: String, Sendable, Hashable, CaseIterable {

        case reflowable

        case prePaginated = "pre-paginated"
    }
}
