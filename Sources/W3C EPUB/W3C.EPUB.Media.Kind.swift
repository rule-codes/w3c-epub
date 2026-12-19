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
        epub: Self.parse("application/epub+zip"),
        package: Self.parse("application/oebps-package+xml"),
        xhtml: Self.parse("application/xhtml+xml"),
        svg: Self.parse("image/svg+xml"),
        css: Self.parse("text/css"),
        javascript: Self.parse("application/javascript"),
        ncx: Self.parse("application/x-dtbncx+xml"),
        smil: Self.parse("application/smil+xml"),
        pls: Self.parse("application/pls+xml")
    )

    private static func parse(_ text: String) -> IETF.RFC.`9110`.MediaType {
        do throws(IETF.RFC.`6838`.MediaType.Error) {
            return try IETF.RFC.`9110`.MediaType(text)
        } catch {
            preconditionFailure("invalid EPUB media type \(text): \(error)")
        }
    }
}
