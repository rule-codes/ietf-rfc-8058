import Foundation
import IETF_RFC_3987
import Testing

@testable import IETF_RFC_8058

enum `ReadmeVerification Tests` {}

extension `ReadmeVerification Tests` {
    @Suite
    struct `README Verification` {

        @Suite
        struct Unit {

            @Test
            func `Example from README: Creating One-Click Unsubscribe`() throws {

                let token = "secure-token-123"

                let oneClick = try IETF.RFC.`8058`.OneClick.Unsubscribe(
                    baseURL: IETF.RFC.`3987`.IRI("https://example.com/unsubscribe"),
                    opaqueToken: token
                )

                #expect(oneClick.opaqueToken == token)
                #expect(oneClick.httpsURI.value.contains("https://example.com/unsubscribe"))
            }
        }

        @Suite
        struct `Edge Case` {

            @Test
            func `Example from README: Token Validation`() throws {
                let token = "valid-token-123"
                let oneClick = try IETF.RFC.`8058`.OneClick.Unsubscribe(
                    baseURL: try .init("https://example.com/unsubscribe"),
                    opaqueToken: token
                )

                #expect(oneClick.validate(token: token) == true)
                #expect(oneClick.validate(token: "wrong-token") == false)
            }
        }

        @Suite
        struct Integration {

            @Test
            func `Example from README: Rendering Email Headers`() throws {
                let token = "token123"
                let oneClick = try IETF.RFC.`8058`.OneClick.Unsubscribe(
                    baseURL: IETF.RFC.`3987`.IRI("https://example.com/unsubscribe"),
                    opaqueToken: token
                )

                let headers = [String: String](oneClickUnsubscribe: oneClick)

                #expect(
                    headers["List-Unsubscribe"]?.contains("https://example.com/unsubscribe") == true
                )
                #expect(headers["List-Unsubscribe-Post"] == "List-Unsubscribe=One-Click")
            }

        }
    }
}
