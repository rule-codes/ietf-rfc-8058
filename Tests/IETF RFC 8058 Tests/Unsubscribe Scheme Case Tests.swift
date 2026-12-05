import IETF_RFC_8058
import IETF_RFC_3987
import Testing

enum `Unsubscribe Scheme Case Tests` {}

extension `Unsubscribe Scheme Case Tests` {
    @Suite
    struct `Unsubscribe scheme case` {
        @Test(arguments: ["HTTPS://example.com/unsubscribe", "Https://example.com/unsubscribe"])
        func `an upper-case HTTPS scheme is HTTPS`(_ base: String) throws {
            _ = try IETF.RFC.`8058`.OneClick.Unsubscribe(baseURL: try IETF.RFC.`3987`.IRI(base), opaqueToken: "abc")
        }

        @Test(arguments: ["http://example.com/unsubscribe", "HTTP://example.com/unsubscribe", "httpsx://example.com/u"])
        func `a non-HTTPS scheme is refused`(_ base: String) {
            #expect(throws: IETF.RFC.`8058`.OneClickError.self) {
                try IETF.RFC.`8058`.OneClick.Unsubscribe(baseURL: try IETF.RFC.`3987`.IRI(base), opaqueToken: "abc")
            }
        }
    }
}
