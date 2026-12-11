public import W3C_EPUB

extension W3C.EPUB.OCF {

    @frozen public struct Container: Sendable, Hashable {

        public var rootfiles: [Rootfile]

        public init(rootfiles: [Rootfile] = []) {
            self.rootfiles = rootfiles
        }
    }
}
