public import IETF_RFC_9110
public import W3C_EPUB

extension W3C.EPUB.OCF.Container {

    @frozen public struct Rootfile: Sendable, Hashable {

        // swift-linter:disable:next raw concept
        // REASON: the OCF full-path attribute, a path inside the container that is written with / on every platform and relative to the container's root, not a path of the file system; looked at File.Path.
        public var fullPath: String

        public var mediaType: IETF.RFC.`9110`.MediaType

        public init(
            // swift-linter:disable:next raw concept
            // REASON: the OCF full-path attribute, a path inside the container that is written with / on every platform and relative to the container's root, not a path of the file system; looked at File.Path.
            fullPath: String,
            mediaType: IETF.RFC.`9110`.MediaType = W3C.EPUB.Media.Kind.package.mediaType
        ) {
            self.fullPath = fullPath
            self.mediaType = mediaType
        }
    }
}
