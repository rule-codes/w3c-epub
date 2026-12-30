# w3c-epub

An independent implementation of W3C EPUB. Not affiliated with, endorsed by or certified by the W3C.

Use this package when you need plain Swift values for the parts of an EPUB publication: the package document with its metadata, manifest and spine, the navigation document, fixed-layout properties and the OCF container.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-epub", branch: "main")`
- `.product(name: "W3C EPUB", package: "w3c-epub")`
- `.product(name: "W3C EPUB Publications", package: "w3c-epub")`
- `.product(name: "W3C EPUB Content Documents", package: "w3c-epub")`
- `.product(name: "W3C EPUB Package Document", package: "w3c-epub")`, which needs `traits: ["PackageDocument"]` on the `.package` line
- `.product(name: "W3C EPUB Navigation Document", package: "w3c-epub")`
- `.product(name: "W3C EPUB Fixed Layouts", package: "w3c-epub")`
- `.product(name: "W3C EPUB Open Container Format", package: "w3c-epub")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `W3C EPUB` (library)
- `W3C EPUB Publications` (library)
- `W3C EPUB Content Documents` (library)
- `W3C EPUB Package Document` (library)
- `W3C EPUB Navigation Document` (library)
- `W3C EPUB Fixed Layouts` (library)
- `W3C EPUB Open Container Format` (library)

## Traits

- `IETFBCP47`
- `PackageDocument`
- `IETFRFC3987`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_EPUB

- `W3C.EPUB` (enum)
- `W3C.EPUB.Media` (enum)
- `W3C.EPUB.Media.Kind` (enum)
- `W3C.EPUB.Version` (struct)

### W3C_EPUB_Content_Documents

- `W3C.EPUB.ContentDocuments` (enum)
- `W3C.EPUB.ContentDocuments.SVGDocument` (struct)
- `W3C.EPUB.ContentDocuments.Stylesheet` (struct)
- `W3C.EPUB.ContentDocuments.XHTMLDocument` (struct)

### W3C_EPUB_Fixed_Layouts

- `W3C.EPUB.FixedLayouts` (enum)
- `W3C.EPUB.FixedLayouts.PageSpread` (enum)
- `W3C.EPUB.FixedLayouts.RenditionLayout` (enum)
- `W3C.EPUB.FixedLayouts.RenditionOrientation` (enum)
- `W3C.EPUB.FixedLayouts.RenditionSpread` (enum)
- `W3C.EPUB.FixedLayouts.Viewport` (struct)

### W3C_EPUB_Navigation_Document

- `W3C.EPUB.NavigationDocument` (enum)
- `W3C.EPUB.NavigationDocument.LandmarkType` (enum)
- `W3C.EPUB.NavigationDocument.Navigation` (struct)
- `W3C.EPUB.NavigationDocument.NavigationItem` (struct)
- `W3C.EPUB.NavigationDocument.NavigationList` (struct)
- `W3C.EPUB.NavigationDocument.NavigationType` (enum)

### W3C_EPUB_Open_Container_Format

- `W3C.EPUB.OCF` (enum)
- `W3C.EPUB.OCF.Compression` (enum)
- `W3C.EPUB.OCF.Container` (struct)
- `W3C.EPUB.OCF.Container.Rootfile` (struct)
- `W3C.EPUB.OCF.ReservedPath` (enum)

### W3C_EPUB_Package_Document

- `W3C.EPUB.PackageDocument` (enum)
- `W3C.EPUB.PackageDocument.Manifest` (struct)
- `W3C.EPUB.PackageDocument.Manifest.Item` (struct)
- `W3C.EPUB.PackageDocument.Metadata` (struct)
- `W3C.EPUB.PackageDocument.Package` (struct)
- `W3C.EPUB.PackageDocument.Spine` (struct)
- `W3C.EPUB.PackageDocument.Spine.ItemRef` (struct)

### W3C_EPUB_Publications

- `W3C.EPUB.Publications` (enum)
- `W3C.EPUB.Publications.ConformanceLevel` (enum)
- `W3C.EPUB.Publications.Publication` (struct)
- `W3C.EPUB.Publications.ResourceType` (enum)
