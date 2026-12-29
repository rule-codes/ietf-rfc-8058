# ietf-rfc-8058

An independent implementation of IETF RFC 8058. Not affiliated with, endorsed by or certified by the IETF.

Use this package when a mailing list you send needs one-click unsubscribe headers, and when your server has to check the token in the unsubscribe request it gets back.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-8058", branch: "main")`
- `.product(name: "IETF RFC 8058", package: "ietf-rfc-8058")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 8058` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_8058

- `IETF.RFC.8058` (enum)
- `IETF.RFC.8058.OneClick` (enum)
- `IETF.RFC.8058.OneClick.Unsubscribe` (struct)
- `IETF.RFC.8058.OneClickError` (enum)
