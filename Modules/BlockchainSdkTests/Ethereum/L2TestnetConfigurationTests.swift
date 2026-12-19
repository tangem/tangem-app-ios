//
//  L2TestnetConfigurationTests.swift
//  BlockchainSdkTests
//
//  Copyright © 2026 Tangem AG. All rights reserved.
//

import Foundation
import Testing
@testable import BlockchainSdk

/// Optimism and Arbitrum testnets moved from Goerli (retired) to Sepolia.
/// These tests pin the chain ids and explorer/faucet links to the Sepolia networks.
struct L2TestnetConfigurationTests {
    private let hash = "0xabc"
    private let address = "0x0000000000000000000000000000000000000001"
    private let contractAddress = "0x0000000000000000000000000000000000000002"

    // MARK: - Optimism

    @Test
    func optimismChainIds() {
        #expect(Blockchain.optimism(testnet: true).chainId == 11155420) // OP Sepolia
        #expect(Blockchain.optimism(testnet: false).chainId == 10)
    }

    @Test
    func optimismTestnetLinksPointToOPSepolia() throws {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .optimism(testnet: true))

        #expect(provider.url(transaction: hash)?.absoluteString == "https://sepolia-optimism.etherscan.io/tx/\(hash)")
        #expect(provider.url(address: address, contractAddress: nil)?.absoluteString == "https://sepolia-optimism.etherscan.io/address/\(address)")
        #expect(
            provider.url(address: address, contractAddress: contractAddress)?.absoluteString
                == "https://sepolia-optimism.etherscan.io/token/\(contractAddress)?a=\(address)"
        )

        let faucetURL = try #require(provider.testnetFaucetURL)
        #expect(faucetURL.absoluteString.contains("optimism-sepolia"))
    }

    @Test
    func optimismMainnetLinksUnchanged() {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .optimism(testnet: false))

        #expect(provider.url(transaction: hash)?.absoluteString == "https://optimistic.etherscan.io/tx/\(hash)")
    }

    // MARK: - Arbitrum

    @Test
    func arbitrumChainIds() {
        #expect(Blockchain.arbitrum(testnet: true).chainId == 421614) // Arbitrum Sepolia
        #expect(Blockchain.arbitrum(testnet: false).chainId == 42161)
    }

    @Test
    func arbitrumTestnetLinksPointToArbitrumSepolia() throws {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .arbitrum(testnet: true))

        #expect(provider.url(transaction: hash)?.absoluteString == "https://sepolia.arbiscan.io/tx/\(hash)")
        #expect(provider.url(address: address, contractAddress: nil)?.absoluteString == "https://sepolia.arbiscan.io/address/\(address)")
        #expect(
            provider.url(address: address, contractAddress: contractAddress)?.absoluteString
                == "https://sepolia.arbiscan.io/token/\(contractAddress)?a=\(address)"
        )

        let faucetURL = try #require(provider.testnetFaucetURL)
        #expect(faucetURL.absoluteString.contains("arbitrum-sepolia"))
    }

    @Test
    func arbitrumMainnetLinksUnchanged() {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .arbitrum(testnet: false))

        #expect(provider.url(transaction: hash)?.absoluteString == "https://arbiscan.io/tx/\(hash)")
    }
}
