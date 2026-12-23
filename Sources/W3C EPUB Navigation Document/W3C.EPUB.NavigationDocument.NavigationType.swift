#if IETFRFC3987
    public import W3C_EPUB

    extension W3C.EPUB.NavigationDocument {

        @frozen public enum NavigationType: String, Hashable, CaseIterable {

            case toc

            case pageList = "page-list"

            case landmarks
        }
    }
#endif
