import IETF_RFC_9110
import ISO_21320
import Testing
import W3C_CSS
import W3C_CSS_Values
import W3C_EPUB
import W3C_EPUB_Fixed_Layouts
import W3C_EPUB_Open_Container_Format

#if PackageDocument || IETFRFC3987
    import IETF_RFC_3987
#endif

#if PackageDocument
    import IETF_BCP_47
    import W3C_EPUB_Package_Document
#endif

#if IETFRFC3987
    import W3C_EPUB_Navigation_Document
#endif

enum `W3C_EPUB_ Tests` {}

extension `W3C_EPUB_ Tests` {
    @Suite
    struct `W3C EPUB Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}

        @Test
        func `Version comparison`() {
            #expect(W3C.EPUB.Version.v2_0_1 < W3C.EPUB.Version.v3_0)
            #expect(W3C.EPUB.Version.v3_0 < W3C.EPUB.Version.v3_2)
            #expect(W3C.EPUB.Version.v3_2 < W3C.EPUB.Version.v3_3)
        }

        @Test
        func `Version 2.0.1 keeps its patch component`() {
            #expect(W3C.EPUB.Version.v2_0_1.description == "2.0.1")
            #expect(W3C.EPUB.Version.v3_3.description == "3.3")
            #expect(W3C.EPUB.Version.v2_0_1 != W3C.EPUB.Version(major: 2, minor: 0))
            #expect(W3C.EPUB.Version(major: 2, minor: 0) < W3C.EPUB.Version.v2_0_1)
            #expect(W3C.EPUB.Version.v2_0_1 < W3C.EPUB.Version(major: 2, minor: 1))
        }

        @Test
        func `Media types`() {
            #expect(W3C.EPUB.Media.Kind.epub.rawValue == "application/epub+zip")
            #expect(W3C.EPUB.Media.Kind.package.rawValue == "application/oebps-package+xml")
            #expect(W3C.EPUB.Media.Kind.xhtml.rawValue == "application/xhtml+xml")
        }

        #if PackageDocument
            @Test
            func `Package metadata`() throws {
                let metadata = W3C.EPUB.PackageDocument.Metadata(
                    identifier: "urn:uuid:12345",
                    title: "Test Book",
                    language: try IETF.BCP.`47`.Tag("en"),
                    creators: ["Author One", "Author Two"]
                )

                #expect(metadata.identifier == "urn:uuid:12345")
                #expect(metadata.title == "Test Book")
                #expect(metadata.language.value == "en")
                #expect(metadata.creators.count == 2)
            }

            @Test
            func `Manifest item`() throws {
                let item = W3C.EPUB.PackageDocument.Manifest.Item(
                    id: "chapter1",
                    href: try IETF.RFC.`3987`.IRI.Reference("text/chapter1.xhtml"),
                    mediaType: W3C.EPUB.Media.Kind.xhtml.mediaType,
                    properties: ["scripted"]
                )

                #expect(item.id == "chapter1")
                #expect(item.properties.contains("scripted"))
            }
        #endif

        #if IETFRFC3987
            @Test
            func `Navigation item hierarchy`() throws {
                let nav = W3C.EPUB.NavigationDocument.NavigationItem(
                    text: "Part 1",
                    children: [
                        W3C.EPUB.NavigationDocument.NavigationItem(
                            text: "Chapter 1",
                            href: try IETF.RFC.`3987`.IRI.Reference("text/ch1.xhtml")
                        ),
                        W3C.EPUB.NavigationDocument.NavigationItem(
                            text: "Chapter 2",
                            href: try IETF.RFC.`3987`.IRI.Reference("text/ch2.xhtml")
                        ),
                    ]
                )

                #expect(nav.children.count == 2)
                #expect(nav.href == nil)
                #expect(nav.children[0].href?.value == "text/ch1.xhtml")
            }
        #endif

        @Test
        func `Fixed layout viewport`() {
            let viewport = W3C.EPUB.FixedLayouts.Viewport(width: 1024, height: 768)
            #expect(viewport.metaContent == "width=1024, height=768")
        }

        @Test
        func `OCF container`() {
            let container = W3C.EPUB.OCF.Container(
                rootfiles: [
                    W3C.EPUB.OCF.Container.Rootfile(fullPath: "OEBPS/content.opf")
                ]
            )

            #expect(container.rootfiles.count == 1)
            #expect(container.rootfiles[0].mediaType == W3C.EPUB.Media.Kind.package.mediaType)
        }
    }
}
