//
//  EthereumExternalLinkProviderTests.swift
//  BlockchainSdkTests
//
//  Copyright © 2026 Tangem AG. All rights reserved.
//

import Foundation
import Testing
@testable import BlockchainSdk

struct EthereumExternalLinkProviderTests {
    private let hash = "0xabc"
    private let address = "0x0000000000000000000000000000000000000001"
    private let contractAddress = "0x0000000000000000000000000000000000000002"

    /// The Ethereum testnet is Sepolia (chain id 11155111), so explorer and faucet links must point there too.
    @Test
    func testnetLinksPointToSepolia() throws {
        let blockchain = Blockchain.ethereum(testnet: true)
        #expect(blockchain.chainId == 11155111)

        let provider = ExternalLinkProviderFactory().makeProvider(for: blockchain)

        #expect(provider.url(transaction: hash)?.absoluteString == "https://sepolia.etherscan.io/tx/\(hash)")
        #expect(provider.url(address: address, contractAddress: nil)?.absoluteString == "https://sepolia.etherscan.io/address/\(address)")
        #expect(
            provider.url(address: address, contractAddress: contractAddress)?.absoluteString
                == "https://sepolia.etherscan.io/token/\(contractAddress)?a=\(address)"
        )

        let faucetURL = try #require(provider.testnetFaucetURL)
        #expect(faucetURL.absoluteString.contains("sepolia"))
    }

    @Test
    func mainnetLinksPointToEtherscan() {
        let provider = ExternalLinkProviderFactory().makeProvider(for: .ethereum(testnet: false))

        #expect(provider.url(transaction: hash)?.absoluteString == "https://etherscan.io/tx/\(hash)")
        #expect(provider.url(address: address, contractAddress: nil)?.absoluteString == "https://etherscan.io/address/\(address)")
    }
}
