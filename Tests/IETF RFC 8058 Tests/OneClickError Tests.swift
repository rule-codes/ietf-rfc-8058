import IETF_RFC_8058
import Testing

@Suite
struct `OneClickError Tests` {

    @Test(arguments: [
        (
            IETF.RFC.`8058`.OneClickError.requiresHTTPS,
            "One-click unsubscribe requires HTTPS URI per RFC 8058 Section 3.1"
        ),
        (
            .invalidToken("a/b"),
            "Invalid opaque token: 'a/b'. Token must be non-empty and URL-safe."
        ),
        (
            .invalidURI("https://example.com/a b"),
            "Invalid URI: 'https://example.com/a b'. URI must be a valid HTTPS IRI."
        ),
    ])
    func `each error says what was refused`(error: IETF.RFC.`8058`.OneClickError, text: String) {
        #expect(error.description == text)
    }
}
