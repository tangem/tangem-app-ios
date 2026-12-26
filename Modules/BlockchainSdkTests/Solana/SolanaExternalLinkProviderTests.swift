//
//  SolanaExternalLinkProviderTests.swift
//  BlockchainSdkTests
//
//  Copyright © 2026 Tangem AG. All rights reserved.
//

import Foundation
import Testing
@testable import BlockchainSdk

struct SolanaExternalLinkProviderTests {
    private let hash = "5abc"
    private let address = "9B5XszUGdMaxCZ7uSQhPzdks5ZQSmWxrmzCSvtJ6Ns6g"
    private let contractAddress = "4zMMC9srt5Ri5X14GAgXhaHii3GnPAEERYPJgZJDncDU"

    /// The app connects to Solana devnet for testnet wallets, so explorer links must open devnet too.
    @Test
    func testnetLinksPointToDevnet() {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .solana(curve: .ed25519_slip0010, testnet: true))

        #expect(provider.url(transaction: hash)?.absoluteString == "https://solscan.io/tx/\(hash)?cluster=devnet")
        #expect(provider.url(address: address, contractAddress: nil)?.absoluteString == "https://solscan.io/account/\(address)?cluster=devnet")
    }

    @Test(arguments: [true, false])
    func tokenLinkHasValidQuery(isTestnet: Bool) throws {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .solana(curve: .ed25519_slip0010, testnet: isTestnet))
        let url = try #require(provider.url(address: address, contractAddress: contractAddress))
        let components = try #require(URLComponents(url: url, resolvingAgainstBaseURL: false))

        var expectedItems = [URLQueryItem(name: "token_address", value: contractAddress)]
        if isTestnet {
            expectedItems.insert(URLQueryItem(name: "cluster", value: "devnet"), at: 0)
        }

        #expect(components.path == "/account/\(address)")
        #expect(components.queryItems == expectedItems)
        #expect(components.fragment == "transfers")
    }

    @Test
    func mainnetLinksHaveNoCluster() {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .solana(curve: .ed25519_slip0010, testnet: false))

        #expect(provider.url(transaction: hash)?.absoluteString == "https://solscan.io/tx/\(hash)")
        #expect(provider.url(address: address, contractAddress: nil)?.absoluteString == "https://solscan.io/account/\(address)")
    }
}
