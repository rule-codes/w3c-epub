public import W3C_EPUB

extension W3C.EPUB.OCF {

    @frozen public enum Compression: Hashable {

        case stored

        case deflated
    }
}
