#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import IETF_RFC_3987
    import IETF_RFC_8058
    import Testing

    extension Allocations {
        static func unsubscribe(
            _ base: some IETF.RFC.`3987`.IRI.Representable
        ) throws(IETF.RFC.`8058`.OneClickError) -> IETF.RFC.`8058`.OneClick.Unsubscribe {
            try IETF.RFC.`8058`.OneClick.Unsubscribe(baseURL: base, opaqueToken: "token123")
        }

        @Test
        func `OneClick.Unsubscribe.init(baseURL: IRI, opaqueToken:) joins the address`() {
            let base = IETF.RFC.`3987`.IRI("https://example.com/unsubscribe")
            Self.record(
                "IETF.RFC.`8058`.OneClick.Unsubscribe.init(baseURL: IETF.RFC.`3987`.IRI, opaqueToken: String)",
                expected: 1
            ) {
                do {
                    Benchmark.consume(try IETF.RFC.`8058`.OneClick.Unsubscribe(baseURL: base, opaqueToken: "token123"))
                } catch {}
            }
        }

        @Test
        func `OneClick.Unsubscribe.init(baseURL: Representable, opaqueToken:) joins the address`() {
            let base = IETF.RFC.`3987`.IRI("https://example.com/unsubscribe")
            Self.record(
                "IETF.RFC.`8058`.OneClick.Unsubscribe.init(baseURL: some IETF.RFC.`3987`.IRI.Representable, opaqueToken: String)",
                expected: 1
            ) {
                do {
                    Benchmark.consume(try Self.unsubscribe(base))
                } catch {}
            }
        }

        @Test
        func `OneClick.Unsubscribe.validate(token:) compares the token`() throws {
            let unsubscribe = try Self.unsubscribe(IETF.RFC.`3987`.IRI("https://example.com/unsubscribe"))
            Self.record("IETF.RFC.`8058`.OneClick.Unsubscribe.validate(token:)", expected: 0) {
                Benchmark.consume(unsubscribe.validate(token: "token123"))
            }
        }

        @Test
        func `Dictionary.init(oneClickUnsubscribe:) writes the headers`() throws {
            let unsubscribe = try Self.unsubscribe(IETF.RFC.`3987`.IRI("https://example.com/unsubscribe"))
            Self.record("[String: String].init(oneClickUnsubscribe:)", expected: 2) {
                Benchmark.consume([String: String](oneClickUnsubscribe: unsubscribe))
            }
        }

        @Test
        func `OneClick.Unsubscribe.init(from:) decodes and checks the address`() throws {
            let unsubscribe = try Self.unsubscribe(IETF.RFC.`3987`.IRI("https://example.com/unsubscribe"))
            let encoded = try JSONEncoder().encode(unsubscribe)
            let decoder = JSONDecoder()
            Self.record("IETF.RFC.`8058`.OneClick.Unsubscribe.init(from:)", expected: 17) {
                do {
                    Benchmark.consume(try decoder.decode(IETF.RFC.`8058`.OneClick.Unsubscribe.self, from: encoded))
                } catch {}
            }
        }
    }
#endif
