public import W3C_EPUB

extension W3C.EPUB.OCF {

    public enum Compression: Sendable, Hashable {

        case stored

        case deflated
    }
}
