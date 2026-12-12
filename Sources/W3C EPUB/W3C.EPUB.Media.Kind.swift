public import IETF_RFC_9110
public import W3C

extension W3C.EPUB.Media {

    @frozen public enum Kind: String, Sendable, Hashable, CaseIterable {

        case epub = "application/epub+zip"

        case package = "application/oebps-package+xml"

        case xhtml = "application/xhtml+xml"

        case svg = "image/svg+xml"

        case css = "text/css"

        case javascript = "application/javascript"

        case ncx = "application/x-dtbncx+xml"

        case smil = "application/smil+xml"

        case pls = "application/pls+xml"
    }
}

extension W3C.EPUB.Media.Kind {

    public var mediaType: IETF.RFC.`9110`.MediaType {
        switch self {
        case .epub: Self.types.epub
        case .package: Self.types.package
        case .xhtml: Self.types.xhtml
        case .svg: Self.types.svg
        case .css: Self.types.css
        case .javascript: Self.types.javascript
        case .ncx: Self.types.ncx
        case .smil: Self.types.smil
        case .pls: Self.types.pls
        }
    }

    private static let types = (
        epub: IETF.RFC.`9110`.MediaType("application", "epub+zip"),
        package: IETF.RFC.`9110`.MediaType("application", "oebps-package+xml"),
        xhtml: IETF.RFC.`9110`.MediaType("application", "xhtml+xml"),
        svg: IETF.RFC.`9110`.MediaType("image", "svg+xml"),
        css: IETF.RFC.`9110`.MediaType("text", "css"),
        javascript: IETF.RFC.`9110`.MediaType("application", "javascript"),
        ncx: IETF.RFC.`9110`.MediaType("application", "x-dtbncx+xml"),
        smil: IETF.RFC.`9110`.MediaType("application", "smil+xml"),
        pls: IETF.RFC.`9110`.MediaType("application", "pls+xml")
    )
}
