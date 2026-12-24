public import IETF_RFC_9110
public import ISO_21320_1
public import W3C_EPUB

extension W3C.EPUB.OCF.Container {

    @frozen public struct Rootfile: Hashable {

        public var fullPath: ISO.`21320`.`1`.Name

        public var mediaType: IETF.RFC.`9110`.MediaType

        public init(
            fullPath: ISO.`21320`.`1`.Name,
            mediaType: IETF.RFC.`9110`.MediaType = W3C.EPUB.Media.Kind.package.mediaType
        ) {
            self.fullPath = fullPath
            self.mediaType = mediaType
        }
    }
}
