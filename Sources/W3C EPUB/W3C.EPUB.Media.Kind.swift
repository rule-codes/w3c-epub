public import IETF_RFC_9110
public import W3C

extension W3C.EPUB.Media {

    @frozen public enum Kind: String, Hashable, CaseIterable {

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
        epub: Self.type(.application, "epub+zip"),
        package: Self.type(.application, "oebps-package+xml"),
        xhtml: Self.type(.application, "xhtml+xml"),
        svg: Self.type(.image, "svg+xml"),
        css: Self.type(.text, "css"),
        javascript: Self.type(.application, "javascript"),
        ncx: Self.type(.application, "x-dtbncx+xml"),
        smil: Self.type(.application, "smil+xml"),
        pls: Self.type(.application, "pls+xml")
    )

    private static func type(
        _ type: IETF.RFC.`6838`.MediaType.Name,
        _ subtype: String
    ) -> IETF.RFC.`9110`.MediaType {
        .init(type: type, subtype: .init(__unchecked: (), rawValue: subtype))
    }
}
