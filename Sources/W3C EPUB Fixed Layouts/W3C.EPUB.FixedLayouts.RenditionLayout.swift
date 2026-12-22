public import W3C_EPUB

extension W3C.EPUB.FixedLayouts {

    @frozen public enum RenditionLayout: String, Hashable, CaseIterable {

        case reflowable

        case prePaginated = "pre-paginated"
    }
}
