public import W3C_EPUB

extension W3C.EPUB.Publications {

    @frozen public enum ResourceType: String, Sendable, Hashable, CaseIterable {

        case contentDocument

        case packageDocument

        case navigationDocument

        case stylesheet

        case image

        case audio

        case video

        case font

        case script

        case foreign
    }
}
