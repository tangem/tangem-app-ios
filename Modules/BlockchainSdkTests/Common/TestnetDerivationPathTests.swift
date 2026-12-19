//
//  TestnetDerivationPathTests.swift
//  BlockchainSdkTests
//
//  Copyright © 2026 Tangem AG. All rights reserved.
//

import Foundation
import Testing
import TangemSdk
@testable import BlockchainSdk

/// SLIP-0010 ed25519 key derivation only supports hardened nodes. Seed-phrase (mobile) wallets derive keys for
/// every supported testnet when they are created, so a single non-hardened ed25519_slip0010 path made wallet creation
/// fail with `failedToDeriveKey` in testnet mode.
struct TestnetDerivationPathTests {
    private let styles: [DerivationStyle] = [.v1, .v2, .v3]

    @Test
    func ed25519Slip0010TestnetPathsAreFullyHardened() throws {
        let blockchains = try allTestnetCases().filter { $0.curve == .ed25519_slip0010 }
        #expect(!blockchains.isEmpty)

        for blockchain in blockchains {
            for style in styles {
                let path = try #require(blockchain.derivationPath(for: style), "\(blockchain.displayName)")

                #expect(path.rawPath == "m/44'/1'/0'/0'/0'", "\(blockchain.displayName)")
                let isFullyHardened = path.nodes.allSatisfy { $0.isHardened }
                #expect(isFullyHardened, "\(blockchain.displayName)")
            }
        }
    }

    @Test
    func otherTestnetPathsKeepPlainBIP44() throws {
        let blockchains = try allTestnetCases().filter {
            $0.curve != .ed25519_slip0010 && $0.curve.supportsDerivation
        }
        #expect(!blockchains.isEmpty)

        for blockchain in blockchains {
            for style in styles {
                let path = try #require(blockchain.derivationPath(for: style), "\(blockchain.displayName)")

                #expect(path == BIP44(coinType: 1).buildPath(), "\(blockchain.displayName)")
            }
        }
    }

    @Test
    func mainnetPathsAreUnchanged() throws {
        let solana = Blockchain.solana(curve: .ed25519_slip0010, testnet: false)
        #expect(solana.derivationPath(for: .v3)?.rawPath == "m/44'/501'/0'")

        let bitcoin = Blockchain.bitcoin(testnet: false)
        #expect(bitcoin.derivationPath(for: .v3)?.rawPath == "m/84'/0'/0'/0/0")
    }

    /// Testnet variants of every mainnet case, built through `Codable` because the `testnet` flag lives in each case.
    /// Blockchains without a testnet decode back to mainnet, so they are dropped.
    private func allTestnetCases() throws -> [Blockchain] {
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let decoded = try Blockchain.allMainnetCases.map { blockchain in
            var json = try #require(
                try JSONSerialization.jsonObject(with: encoder.encode(blockchain)) as? [String: Any]
            )
            json["testnet"] = true
            return try decoder.decode(Blockchain.self, from: JSONSerialization.data(withJSONObject: json))
        }

        return decoded.filter(\.isTestnet)
    }
}
