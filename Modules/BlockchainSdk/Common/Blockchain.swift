//
//  Blockchain.swift
//  BlockchainSdk
//
//  Created by [REDACTED_AUTHOR]
//  Copyright © 2019 Tangem AG. All rights reserved.
//

import Foundation
import TangemSdk
import enum WalletCore.CoinType

// MARK: - Base

/// This enum should be indirect because of memory issues on iOS15
@available(iOS 13.0, *)
public indirect enum Blockchain: Equatable, Hashable {
    case bitcoin(testnet: Bool)
    case litecoin
    case stellar(curve: EllipticCurve, testnet: Bool)
    case ethereum(testnet: Bool)
    case ethereumPoW(testnet: Bool)
    case disChain // ex-EthereumFair
    case ethereumClassic(testnet: Bool)
    case rsk
    case bitcoinCash
    case binance(testnet: Bool)
    case cardano(extended: Bool)
    case xrp(curve: EllipticCurve)
    case ducatus
    case tezos(curve: EllipticCurve)
    case dogecoin
    case bsc(testnet: Bool)
    case polygon(testnet: Bool)
    case avalanche(testnet: Bool)
    case solana(curve: EllipticCurve, testnet: Bool)
    case fantom(testnet: Bool)
    case polkadot(curve: EllipticCurve, testnet: Bool)
    case kusama(curve: EllipticCurve)
    case azero(curve: EllipticCurve, testnet: Bool)
    case tron(testnet: Bool)
    case arbitrum(testnet: Bool)
    case dash(testnet: Bool)
    case gnosis
    case optimism(testnet: Bool)
    case ton(curve: EllipticCurve, testnet: Bool)
    case kava(testnet: Bool)
    case kaspa(testnet: Bool)
    case ravencoin(testnet: Bool)
    case cosmos(testnet: Bool)
    case terraV1
    case terraV2
    case cronos
    case telos(testnet: Bool)
    case octa
    case chia(testnet: Bool)
    case near(curve: EllipticCurve, testnet: Bool)
    case decimal(testnet: Bool)
    case veChain(testnet: Bool)
    case xdc(testnet: Bool)
    case algorand(curve: EllipticCurve, testnet: Bool)
    case shibarium(testnet: Bool)
    case aptos(curve: EllipticCurve, testnet: Bool)
    case hedera(curve: EllipticCurve, testnet: Bool)
    case areon(testnet: Bool)
    case playa3ullGames
    case pulsechain(testnet: Bool)
    case aurora(testnet: Bool)
    case manta(testnet: Bool)
    case zkSync(testnet: Bool)
    case moonbeam(testnet: Bool)
    case polygonZkEVM(testnet: Bool)
    case moonriver(testnet: Bool)
    case mantle(testnet: Bool)
    case flare(testnet: Bool)
    case taraxa(testnet: Bool)
    case radiant(testnet: Bool)
    case base(testnet: Bool)
    case joystream(curve: EllipticCurve)
    case bittensor(curve: EllipticCurve)
    case koinos(testnet: Bool)
    case internetComputer
    case cyber(testnet: Bool)
    case blast(testnet: Bool)
    case sui(curve: EllipticCurve, testnet: Bool)
    case filecoin
    case sei(testnet: Bool)
    case seiEvm(testnet: Bool)
    case gonka(testnet: Bool)
    /// EVM
    case energyWebEVM(testnet: Bool)
    /// Polkadot parachain
    case energyWebX(curve: EllipticCurve)
    case core(testnet: Bool)
    case canxium
    case casper(curve: EllipticCurve, testnet: Bool)
    case chiliz(testnet: Bool)
    case xodex
    case clore
    case fact0rn
    case odysseyChain(testnet: Bool)
    case bitrock(testnet: Bool)
    case apeChain(testnet: Bool)
    case sonic(testnet: Bool)
    case alephium(testnet: Bool)
    case vanar(testnet: Bool)
    case zkLinkNova(testnet: Bool)
    case pepecoin(testnet: Bool)
    case hyperliquidEVM(testnet: Bool)
    case quai(testnet: Bool)
    case scroll(testnet: Bool)
    case linea(testnet: Bool)
    case monad(testnet: Bool)
    case igra(testnet: Bool)
    case robinhood(testnet: Bool)
    case arbitrumNova
    case plasma(testnet: Bool)
    case adi(testnet: Bool)
    case electroneum(testnet: Bool)
    case arc(testnet: Bool)
    case publicMasterpiece
    case onyx(testnet: Bool)
    case zeniq
    case katana(testnet: Bool)
    case xLayer(testnet: Bool)
    case ink(testnet: Bool)

    public var isTestnet: Bool {
        switch self {
        case .bitcoin(let testnet),
             .ethereum(let testnet),
             .bsc(let testnet),
             .ethereumClassic(let testnet),
             .binance(let testnet),
             .polygon(let testnet),
             .avalanche(let testnet),
             .fantom(let testnet),
             .tron(let testnet),
             .arbitrum(let testnet),
             .dash(let testnet),
             .optimism(let testnet),
             .ethereumPoW(let testnet),
             .kava(let testnet),
             .ravencoin(let testnet),
             .cosmos(let testnet),
             .telos(let testnet),
             .chia(let testnet),
             .decimal(let testnet),
             .veChain(let testnet),
             .xdc(let testnet),
             .areon(let testnet),
             .pulsechain(let testnet),
             .aurora(let testnet),
             .manta(let testnet),
             .zkSync(let testnet),
             .moonbeam(let testnet),
             .polygonZkEVM(let testnet),
             .moonriver(let testnet),
             .mantle(let testnet),
             .flare(let testnet),
             .taraxa(let testnet),
             .radiant(let testnet),
             .base(let testnet),
             .koinos(let testnet),
             .cyber(let testnet),
             .blast(let testnet),
             .sei(let testnet),
             .seiEvm(let testnet),
             .gonka(let testnet),
             .kaspa(let testnet),
             .energyWebEVM(let testnet),
             .core(let testnet),
             .chiliz(let testnet),
             .odysseyChain(let testnet),
             .bitrock(let testnet),
             .apeChain(let testnet),
             .sonic(let testnet),
             .alephium(let testnet),
             .vanar(let testnet),
             .zkLinkNova(let testnet),
             .pepecoin(let testnet),
             .hyperliquidEVM(let testnet),
             .quai(let testnet),
             .scroll(let testnet),
             .linea(let testnet),
             .monad(let testnet),
             .igra(let testnet),
             .robinhood(let testnet),
             .plasma(let testnet),
             .adi(let testnet),
             .electroneum(let testnet),
             .arc(let testnet),
             .onyx(let testnet),
             .katana(let testnet),
             .xLayer(let testnet),
             .ink(let testnet):
            return testnet
        case .litecoin,
             .ducatus,
             .cardano,
             .xrp,
             .rsk,
             .tezos,
             .dogecoin,
             .kusama,
             .terraV1,
             .terraV2,
             .cronos,
             .octa,
             .bitcoinCash,
             .gnosis,
             .disChain,
             .playa3ullGames,
             .joystream,
             .internetComputer,
             .bittensor,
             .filecoin,
             .energyWebX,
             .canxium,
             .xodex,
             .clore,
             .fact0rn,
             .arbitrumNova,
             .publicMasterpiece,
             .zeniq:
            return false
        case .stellar(_, let testnet),
             .hedera(_, let testnet),
             .solana(_, let testnet),
             .polkadot(_, let testnet),
             .azero(_, let testnet),
             .ton(_, let testnet),
             .near(_, let testnet),
             .algorand(_, let testnet),
             .aptos(_, let testnet),
             .shibarium(let testnet),
             .sui(_, let testnet),
             .casper(_, let testnet):
            return testnet
        }
    }

    public var curve: EllipticCurve {
        switch self {
        case .cardano:
            return .ed25519
        case .stellar(let curve, _),
             .solana(let curve, _),
             .polkadot(let curve, _),
             .kusama(let curve),
             .azero(let curve, _),
             .joystream(let curve),
             .ton(let curve, _),
             .xrp(let curve),
             .tezos(let curve),
             .near(let curve, _),
             .algorand(let curve, _),
             .aptos(let curve, _),
             .hedera(let curve, _),
             .bittensor(let curve),
             .sui(let curve, _),
             .energyWebX(let curve),
             .casper(let curve, _):
            return curve
        case .chia:
            return .bls12381_G2_AUG
        default:
            return .secp256k1
        }
    }

    /// Allows to send to your own address
    public var supportsCompound: Bool {
        switch self {
        case .ton: true
        case _ where isUTXO: true
        default: false
        }
    }

    /// Just drop the last node to generate XPUB
    /// https://iancoleman.io/bip39/
    public var isBip44DerivationStyleXPUB: Bool {
        isUTXO
    }

    public var isUTXO: Bool {
        switch self {
        case .bitcoin,
             .bitcoinCash,
             .litecoin,
             .dogecoin,
             .dash,
             .kaspa,
             .ravencoin,
             .ducatus,
             .radiant,
             .fact0rn,
             .sui,
             .pepecoin,
             .alephium:
            return true
        default:
            return false
        }
    }

    public var decimalCount: Int {
        switch self {
        case .bitcoin,
             .litecoin,
             .bitcoinCash,
             .ducatus,
             .binance,
             .dogecoin,
             .dash,
             .kaspa,
             .ravencoin,
             .hedera,
             .radiant,
             .internetComputer,
             .koinos,
             .aptos,
             .clore,
             .fact0rn,
             .pepecoin:
            return 8
        case .ethereum,
             .ethereumClassic,
             .ethereumPoW,
             .disChain,
             .rsk,
             .bsc,
             .polygon,
             .avalanche,
             .fantom,
             .arbitrum,
             .gnosis,
             .optimism,
             .kava,
             .cronos,
             .telos,
             .octa,
             .decimal,
             .veChain,
             .xdc,
             .shibarium,
             .areon,
             .playa3ullGames,
             .pulsechain,
             .aurora,
             .manta,
             .zkSync,
             .moonbeam,
             .polygonZkEVM,
             .moonriver,
             .mantle,
             .flare,
             .taraxa,
             .base,
             .cyber,
             .blast,
             .filecoin,
             .energyWebEVM,
             .energyWebX,
             .core,
             .canxium,
             .chiliz,
             .xodex,
             .odysseyChain,
             .bitrock,
             .apeChain,
             .sonic,
             .alephium,
             .vanar,
             .zkLinkNova,
             .hyperliquidEVM,
             .quai,
             .scroll,
             .linea,
             .monad,
             .igra,
             .robinhood,
             .arbitrumNova,
             .plasma,
             .adi,
             .electroneum,
             .arc,
             .publicMasterpiece,
             .onyx,
             .zeniq,
             .katana,
             .xLayer,
             .ink,
             .seiEvm:
            return 18
        case .cardano,
             .xrp,
             .tezos,
             .tron,
             .cosmos,
             .terraV1,
             .terraV2,
             .sei:
            return 6
        case .stellar:
            return 7
        case .solana, .ton, .bittensor, .sui, .casper, .gonka:
            return 9
        case .polkadot(_, let testnet):
            return testnet ? 12 : 10
        case .kusama,
             .azero,
             .chia:
            return 12
        case .joystream:
            return 10
        case .near:
            return 24
        case .algorand:
            return 6
        }
    }

    public var displayDecimalCount: Int {
        switch self {
        case .arc:
            6
        case .onyx:
            8
        default:
            decimalCount
        }
    }

    public var currencySymbol: String {
        switch self {
        case .bitcoin:
            return "BTC"
        case .litecoin:
            return "LTC"
        case .stellar:
            return "XLM"
        case .ethereum,
             .arbitrum,
             .optimism,
             .aurora,
             .manta,
             .zkSync,
             .polygonZkEVM,
             .base,
             .cyber,
             .blast,
             .zkLinkNova,
             .scroll,
             .linea,
             .robinhood,
             .arbitrumNova,
             .katana,
             .ink:
            return "ETH"
        case .ethereumClassic:
            return "ETC"
        case .rsk:
            return "RBTC"
        case .bitcoinCash:
            return "BCH"
        case .binance:
            return "BNB"
        case .ducatus:
            return "DUC"
        case .cardano:
            return "ADA"
        case .xrp:
            return "XRP"
        case .tezos:
            return "XTZ"
        case .dogecoin:
            return "DOGE"
        case .bsc:
            return "BNB"
        case .polygon:
            return "POL"
        case .avalanche:
            return "AVAX"
        case .solana:
            return "SOL"
        case .fantom:
            return "FTM"
        case .polkadot(_, let testnet):
            return testnet ? "WND" : "DOT"
        case .kusama:
            return "KSM"
        case .azero:
            return "AZERO"
        case .tron:
            return "TRX"
        case .dash(let testnet):
            return testnet ? "tDASH" : "DASH"
        case .gnosis:
            return "xDAI"
        case .ethereumPoW:
            return "ETHW"
        case .disChain:
            return "DIS"
        case .ton:
            return "GRAM"
        case .kava:
            return "KAVA"
        case .kaspa:
            return "KAS"
        case .ravencoin:
            return "RVN"
        case .cosmos:
            return "ATOM"
        case .terraV1:
            return "LUNC"
        case .terraV2:
            return "LUNA"
        case .cronos:
            return "CRO"
        case .telos:
            return "TLOS"
        case .octa:
            return "OCTA"
        case .chia(let testnet):
            return testnet ? "TXCH" : "XCH"
        case .near:
            return "NEAR"
        case .decimal:
            return "DEL"
        case .veChain:
            return "VET"
        case .xdc:
            return "XDC"
        case .algorand:
            return "ALGO"
        case .shibarium:
            return "BONE"
        case .aptos:
            return "APT"
        case .hedera:
            return "HBAR"
        case .areon:
            return isTestnet ? "TAREA" : "AREA"
        case .playa3ullGames:
            return "3ULL"
        case .pulsechain:
            return isTestnet ? "tPLS" : "PLS"
        case .moonbeam:
            return isTestnet ? "DEV" : "GLMR"
        case .moonriver:
            return isTestnet ? "DEV" : "MOVR"
        case .mantle:
            return "MNT"
        case .flare:
            return isTestnet ? "C2FLR" : "FLR"
        case .taraxa:
            return "TARA"
        case .radiant:
            return "RXD"
        case .joystream:
            return "JOY"
        case .bittensor:
            return "TAO"
        case .koinos:
            return isTestnet ? "tKOIN" : "KOIN"
        case .internetComputer:
            return "ICP"
        case .sui:
            return "SUI"
        case .filecoin:
            return "FIL"
        case .sei,
             .seiEvm:
            return "SEI"
        case .gonka:
            return "GONKA"
        case .energyWebEVM:
            return isTestnet ? "VT" : "EWT"
        case .energyWebX:
            return "EWT"
        case .core:
            return isTestnet ? "tCORE" : "CORE"
        case .canxium:
            return "CAU"
        case .casper:
            return "CSPR"
        case .chiliz:
            return "CHZ"
        case .xodex:
            return "XODEX"
        case .clore:
            return "CLORE"
        case .fact0rn:
            return "FACT"
        case .odysseyChain:
            return "DIONE"
        case .bitrock:
            return "BROCK"
        case .apeChain:
            return "APE"
        case .sonic:
            return "S"
        case .alephium:
            return "ALPH"
        case .vanar:
            return isTestnet ? "VG" : "VANRY"
        case .pepecoin:
            return "PEP"
        case .hyperliquidEVM:
            return "HYPE"
        case .quai:
            return "QUAI"
        case .monad:
            return "MON"
        case .igra:
            return "iKAS"
        case .plasma:
            return "XPL"
        case .adi:
            return "ADI"
        case .electroneum:
            return "ETN"
        case .arc:
            return "USDC"
        case .publicMasterpiece:
            return "PMT"
        case .onyx:
            return "XCN"
        case .zeniq:
            return "ZENIQ"
        case .xLayer:
            return "OKB"
        }
    }

    public var displayName: String {
        let testnetSuffix = isTestnet ? " Testnet" : ""

        switch self {
        case .bitcoinCash:
            return "Bitcoin Cash" + testnetSuffix
        case .ethereumClassic:
            return "Ethereum Classic" + testnetSuffix
        case .ethereumPoW:
            return "Ethereum PoW" + testnetSuffix
        case .disChain:
            return "DisChain (ETHF)" + testnetSuffix
        case .xrp:
            return "XRP Ledger"
        case .rsk:
            return "\(self)".uppercased()
        case .bsc:
            return "BNB Smart Chain" + testnetSuffix
        case .binance:
            return "BNB Beacon Chain" + testnetSuffix
        case .avalanche:
            return "Avalanche C-Chain" + testnetSuffix
        case .fantom:
            return isTestnet ? "Fantom" + testnetSuffix : "Fantom Opera"
        case .polkadot:
            return "Polkadot Asset Hub" + testnetSuffix + (isTestnet ? " (Westend)" : "")
        case .azero:
            return "Aleph Zero" + testnetSuffix
        case .gnosis:
            return "Gnosis Chain" + testnetSuffix
        case .optimism:
            return "Optimistic Ethereum" + testnetSuffix
        case .kava:
            return "Kava EVM"
        case .terraV1:
            return "Terra Classic"
        case .terraV2:
            return "Terra"
        case .cronos:
            return "Cronos EVM"
        case .telos:
            return "Telos EVM"
        case .octa:
            return "OctaSpace"
        case .chia:
            return "Chia"
        case .near:
            return "NEAR Protocol" + testnetSuffix
        case .decimal:
            return "Decimal Smart Chain" + testnetSuffix
        case .xdc:
            return "XDC Network"
        case .arbitrum:
            return "Arbitrum One" + testnetSuffix
        case .areon:
            return "Areon Network" + testnetSuffix
        case .playa3ullGames:
            return "PLAYA3ULL GAMES"
        case .pulsechain:
            let testnetSuffix = testnetSuffix + (isTestnet ? " v4" : "")
            return "Pulsechain" + testnetSuffix
        case .polygonZkEVM:
            return "Polygon zkEVM" + testnetSuffix
        case .zkSync:
            return "zkSync Era" + testnetSuffix
        case .manta:
            return "Manta Pacific" + testnetSuffix
        case .internetComputer:
            return "Internet Computer"
        case .sui:
            return "Sui"
        case .sei:
            return "Sei" + testnetSuffix
        case .seiEvm:
            return "Sei EVM" + testnetSuffix
        case .gonka:
            return "Gonka" + testnetSuffix
        case .energyWebEVM:
            return "Energy Web Chain" + (isTestnet ? " Volta Testnet" : "")
        case .energyWebX:
            return "Energy Web X" + (isTestnet ? " Paseo Testnet" : "")
        case .chiliz:
            return "Chiliz" + (isTestnet ? "Spicy Testnet " : "")
        case .odysseyChain:
            return "Odyssey Chain" + testnetSuffix
        case .bitrock:
            return "Bitrock" + testnetSuffix
        case .apeChain:
            return isTestnet ? "Curtis Testnet" : "ApeChain"
        case .sonic:
            return "Sonic" + (isTestnet ? " Blaze Testnet" : "")
        case .vanar:
            return isTestnet ? "Vanguard Testnet" : "Vanar Chain"
        case .zkLinkNova:
            return isTestnet ? "zkLink Nova Sepolia Testnet" : "zkLink Nova"
        case .hyperliquidEVM:
            return isTestnet ? "Hyperliquid EVM Testnet" : "Hyperliquid EVM"
        case .quai:
            return isTestnet ? "Quai Orchard Testnet" : "Quai Network"
        case .monad:
            return "Monad" + testnetSuffix
        case .igra:
            return "Igra" + testnetSuffix
        case .robinhood:
            return "Robinhood Chain" + testnetSuffix
        case .arbitrumNova:
            return "Arbitrum Nova"
        case .adi:
            return "ADI" + testnetSuffix
        case .electroneum:
            return "Electroneum" + testnetSuffix
        case .arc:
            return "Arc" + testnetSuffix
        case .publicMasterpiece:
            return "Public Masterpiece"
        case .onyx:
            return "Onyx" + testnetSuffix
        case .zeniq:
            return "Zeniq"
        case .katana:
            return isTestnet ? "Katana Bokuto Testnet" : "Katana"
        case .xLayer:
            return "X Layer" + testnetSuffix
        case .ink:
            return isTestnet ? "Ink Sepolia Testnet" : "Ink"
        default:
            var name = "\(self)".capitalizingFirstLetter()
            if let index = name.firstIndex(of: "(") {
                name = String(name.prefix(upTo: index))
            }
            return name + testnetSuffix
        }
    }

    public var coinDisplayName: String {
        switch self {
        case _ where isL2EthereumNetwork:
            "\(displayName) (ETH)"
        case .ton:
            "Gram"
        case .fantom:
            "Fantom"
        case .odysseyChain:
            "Dione"
        case .apeChain:
            "ApeCoin"
        case .arc:
            "USDC"
        default:
            displayName
        }
    }

    /// Provides a more descriptive display name for the fee currency (ETH) for some Ethereum L2s,
    /// for example: `'Optimistic Ethereum (ETH)'` instead of just `'ETH'`
    public var feeDisplayName: String {
        switch self {
        case .arbitrum,
             .optimism,
             .aurora,
             .manta,
             .zkSync,
             .polygonZkEVM,
             .base,
             .cyber,
             .blast:
            return displayName + " (\(currencySymbol))"
        default:
            return currencySymbol
        }
    }

    /// Should be used as blockchain identifier
    public var coinId: String {
        id(type: .coin)
    }

    /// Should be used to:
    /// - Get a list of coins as the `networkIds` parameter
    /// - Synchronization of user coins on the server
    public var networkId: String {
        id(type: .network)
    }

    /// Should be used to get the actual currency rate.
    public var currencyId: String {
        if isL2EthereumNetwork {
            return Blockchain.ethereum(testnet: isTestnet).coinId
        }

        return coinId
    }

    public var tokenTypeName: String? {
        switch self {
        case .ethereum: return "ERC20"
        case .binance: return "BEP2"
        case .bsc: return "BEP20"
        case .tron: return "TRC20"
        case .ton: return "TON"
        case .veChain: return "VIP180"
        case .xdc: return "XRC20"
        case .hedera: return "HTS"
        case .kaspa: return "KRC20"
        default:
            return nil
        }
    }

    public var canHandleTokens: Bool {
        switch self {
        case .taraxa,
             .energyWebEVM,
             .publicMasterpiece:
            return false
        case .binance,
             .solana,
             .tron,
             .terraV1,
             .veChain,
             .hedera,
             .ton,
             .cardano,
             .kaspa,
             .sui,
             .stellar,
             .xrp:
            return true
        case _ where isEvm:
            return true
        default:
            return false
        }
    }

    public var canHandleCustomTokens: Bool {
        return canHandleTokens
    }

    public var hasMemo: Bool {
        switch self {
        case .stellar,
             .binance,
             .ton,
             .cosmos,
             .terraV1,
             .terraV2,
             .algorand,
             .hedera,
             .sei,
             .gonka,
             .internetComputer,
             .casper:
            true
        default:
            false
        }
    }

    public var hasDestinationTag: Bool {
        switch self {
        case .xrp:
            true
        default:
            false
        }
    }

    public var feePaidCurrency: FeePaidCurrency {
        switch self {
        case .terraV1:
            return .sameCurrency
        case .veChain:
            return .token(value: VeChainWalletManager.Constants.energyToken)
        case .koinos:
            return .feeResource(type: .mana)
        default:
            return .coin
        }
    }

    public func isFeeApproximate(for amountType: Amount.AmountType) -> Bool {
        switch self {
        case .stellar,
             .ton,
             .near,
             .aptos,
             .hedera,
             .koinos:
            return true
        case .tron,
             .veChain:
            if case .token = amountType {
                return true
            }

            return false
        case _ where isEvm:
            return true
        default:
            return false
        }
    }

    public var isParallelTransactionAllowed: Bool {
        switch self {
        case _ where isEvm:
            true
        case .tron:
            true
        default:
            false
        }
    }

    /// This parameter is used to process the commission parameter when sending the token
    public var allowsZeroFeePaid: Bool {
        switch self {
        case .xodex:
            return true
        default:
            return false
        }
    }

    public var isTransactionAsync: Bool {
        switch self {
        case .ton:
            true
        default:
            false
        }
    }

    /// A flag indicating whether custom tokens can be added for this blockchain.
    ///
    /// This property is used to determine if custom tokens are supported for this blockchain.
    ///
    /// - Returns: `false` for networks where custom tokens are not supported (e.g. `.quai`),
    ///   and `true` for all others.
    public var isSupportedNetworkCustomDerivation: Bool {
        switch self {
        case .quai:
            false
        default:
            true
        }
    }
}

// MARK: - Ethereum based blockchain definition

@available(iOS 13.0, *)
public extension Blockchain {
    var isEvm: Bool { chainId != nil }

    var isGaslessTransactionSupported: Bool {
        switch self {
        case .ethereum: true
        case .bsc: true
        case .base: true
        case .arbitrum: true
        case .polygon: true
        case .tron: true
        default: false
        }
    }

    /// Only for Ethereum compatible blockchains
    /// https://chainlist.org
    var chainId: Int? {
        switch self {
        case .ethereum: return isTestnet ? 11155111 : 1
        case .ethereumClassic: return isTestnet ? 6 : 61 // https://besu.hyperledger.org/en/stable/Concepts/NetworkID-And-ChainID/
        case .ethereumPoW: return isTestnet ? 10002 : 10001
        case .disChain: return 513100
        case .rsk: return 30
        case .bsc: return isTestnet ? 97 : 56
        case .polygon: return isTestnet ? 80001 : 137
        case .avalanche: return isTestnet ? 43113 : 43114
        case .fantom: return isTestnet ? 4002 : 250
        case .arbitrum: return isTestnet ? 421613 : 42161
        case .gnosis: return 100
        case .optimism: return isTestnet ? 420 : 10
        case .kava: return isTestnet ? 2221 : 2222
        case .cronos: return 25
        case .telos: return isTestnet ? 41 : 40
        case .octa: return isTestnet ? 800002 : 800001
        case .decimal: return isTestnet ? 202020 : 75
        case .xdc: return isTestnet ? 51 : 50
        case .shibarium: return isTestnet ? 157 : 109
        case .areon: return isTestnet ? 462 : 463
        case .playa3ullGames: return 3011
        case .pulsechain: return isTestnet ? 943 : 369
        case .aurora: return isTestnet ? 1313161555 : 1313161554
        case .manta: return isTestnet ? 3441005 : 169
        case .zkSync: return isTestnet ? 300 : 324
        case .moonbeam: return isTestnet ? 1287 : 1284
        case .polygonZkEVM: return isTestnet ? 2442 : 1101
        case .moonriver: return isTestnet ? 1287 : 1285
        case .mantle: return isTestnet ? 5001 : 5000
        case .flare: return isTestnet ? 114 : 14
        case .taraxa: return isTestnet ? 842 : 841
        case .base: return isTestnet ? 84532 : 8453
        case .cyber: return isTestnet ? 111557560 : 7560
        case .blast: return isTestnet ? 168587773 : 81457
        case .energyWebEVM: return isTestnet ? 73799 : 246
        case .core: return isTestnet ? 1115 : 1116
        case .canxium: return 3003
        case .chiliz: return isTestnet ? 88882 : 88888
        case .xodex: return 2415
        case .odysseyChain: return isTestnet ? 131313 : 153153
        case .bitrock: return isTestnet ? 7771 : 7171
        case .apeChain: return isTestnet ? 33111 : 33139
        case .sonic: return isTestnet ? 57054 : 146
        case .vanar: return isTestnet ? 78600 : 2040
        case .zkLinkNova: return isTestnet ? 810181 : 810180
        case .hyperliquidEVM: return isTestnet ? 998 : 999
        case .quai: return isTestnet ? 15000 : 9
        case .scroll: return isTestnet ? 534351 : 534352
        case .linea: return isTestnet ? 59141 : 59144
        case .monad: return isTestnet ? 10143 : 143
        case .igra: return isTestnet ? 38836 : 38833
        case .robinhood: return isTestnet ? 46630 : 4663
        case .arbitrumNova: return 42170
        case .plasma: return isTestnet ? 9746 : 9745
        case .adi: return isTestnet ? 99999 : 36900
        case .electroneum: return isTestnet ? 5201420 : 52014
        case .arc: return isTestnet ? 5042002 : 5042
        case .publicMasterpiece: return 290290
        case .onyx: return isTestnet ? 8901 : 327
        case .zeniq: return 383414847825
        case .katana: return isTestnet ? 737373 : 747474
        case .xLayer: return isTestnet ? 1952 : 196
        case .ink: return isTestnet ? 763373 : 57073
        case .seiEvm: return isTestnet ? 1328 : 1329
        default:
            return nil
        }
    }

    var isL2EthereumNetwork: Bool {
        switch self {
        case .arbitrum,
             .optimism,
             .aurora,
             .manta,
             .zkSync,
             .polygonZkEVM,
             .base,
             .cyber,
             .blast,
             .zkLinkNova,
             .scroll,
             .linea,
             .robinhood,
             .arbitrumNova,
             .katana,
             .ink:
            return true
        default:
            return false
        }
    }

    /// Only for Ethereum compatible blockchains
    var supportsEIP1559: Bool {
        guard isEvm else {
            return false
        }

        switch self {
        case .ethereum: return true
        case .ethereumClassic: return false // eth_feeHistory all zeroes
        case .ethereumPoW: return false // eth_feeHistory with zeros
        case .disChain: return false // eth_feeHistory with zeros
        case .rsk: return false
        case .bsc: return true
        case .polygon: return true
        case .avalanche: return true
        case .fantom: return true
        case .arbitrum: return true
        case .gnosis: return true
        case .optimism: return true
        case .kava: return false // eth_feeHistory zero or null
        case .cronos: return true
        case .telos: return false
        case .octa: return false // eth_feeHistory all zeroes
        case .decimal: return true
        case .xdc: return false
        case .shibarium: return false // wrong base fee in eth_feeHistory. wei instead of gwei
        case .areon: return true
        case .playa3ullGames: return true
        case .pulsechain: return true
        case .aurora: return false
        case .manta: return true
        case .zkSync: return false
        case .moonbeam: return false
        case .polygonZkEVM: return false
        case .moonriver: return false
        case .mantle: return true
        case .flare: return true
        case .taraxa: return false
        case .base: return true
        case .cyber: return false
        case .blast: return false
        // By default, eth_feeHistory returns the error:
        // "Invalid params: invalid type: integer 5, expected a 0x-prefixed hex string with length between (0; 64]."
        // To fix this, the integer 5 in the EthereumTarget's params for .feeHistory should be replaced with "0x5".
        // This change hasn't been made to avoid impacting other functionality, especially since the .energyWebEVM request isn't currently used.
        case .energyWebEVM: return false // eth_feeHistory all zeroes
        case .core: return false
        case .chiliz: return false
        case .xodex: return false
        case .canxium: return true
        case .odysseyChain: return true
        case .bitrock: return false // eth_feeHistory all zeroes
        case .apeChain: return true
        case .vanar: return false // eth_feeHistory baseFeePerGas is zeroes
        case .sonic: return true
        case .zkLinkNova: return false // eth_feeHistory method returns error
        case .hyperliquidEVM: return true
        case .quai: return false // eth_feeHistory method returns error
        case .scroll: return true
        case .linea: return true
        case .monad: return true
        case .igra: return true
        case .robinhood: return true
        case .arbitrumNova: return true
        case .plasma: return true
        case .adi: return false // eth_feeHistory respond without reward field, further logic produces error
        case .electroneum: return true
        case .arc: return true
        case .publicMasterpiece: return true
        case .onyx: return false // eth_feeHistory baseFeePerGas is zeroes
        case .zeniq: return false
        case .katana: return true
        case .xLayer: return true
        case .ink: return true
        case .seiEvm: return true
        default:
            assertionFailure("Don't forget about evm here")
            return false
        }
    }
}

// MARK: - Address creation

@available(iOS 13.0, *)
public extension Blockchain {
    func derivationPath(for style: DerivationStyle) -> DerivationPath? {
        guard curve.supportsDerivation else {
            return nil
        }

        if isTestnet {
            return testnetDerivationPath
        }

        return style.provider.derivationPath(for: self)
    }
}

extension Blockchain {
    /// One shared path for every testnet: BIP44 with coin type 1.
    /// SLIP-0010 ed25519 only supports hardened derivation, so for that curve every node is hardened.
    /// The plain BIP44 path ends in non-hardened change/index nodes, which ed25519_slip0010 key derivation rejects.
    var testnetDerivationPath: DerivationPath {
        let bip44 = BIP44(coinType: 1)

        guard curve == .ed25519_slip0010 else {
            return bip44.buildPath()
        }

        return DerivationPath(nodes: [
            .hardened(BIP44.purpose),
            .hardened(bip44.coinType),
            .hardened(bip44.account),
            .hardened(bip44.change.index),
            .hardened(bip44.addressIndex),
        ])
    }
}

// MARK: - Sharing options

@available(iOS 13.0, *)
public extension Blockchain {
    var qrPrefixes: [String] {
        switch self {
        case .bitcoin:
            return ["bitcoin:"]
        case .ethereum:
            return isTestnet ? [] : ["ethereum:", "ethereum:pay-"] // "pay-" defined in ERC-681
        case .litecoin:
            return ["litecoin:"]
        case .xrp:
            return ["xrpl:", "ripple:", "xrp:"]
        case .binance:
            return ["bnb:"]
        case .dogecoin:
            return ["doge:", "dogecoin:"]
        case .solana:
            return ["solana:"]
        case .tron:
            return ["tron:"]
        case .ton:
            return ["ton://transfer/", "ton:"]
        case .bitcoinCash:
            return ["bitcoincash:"]
        case .dash:
            return ["dash:"]
        default:
            return []
        }
    }

    func getShareString(from address: String) -> String {
        switch self {
        case .bitcoin, .ethereum, .litecoin, .binance:
            return "\(qrPrefixes.first ?? "")\(address)"
        default:
            return "\(address)"
        }
    }
}

// MARK: - Codable

@available(iOS 13.0, *)
extension Blockchain: Codable {
    public var codingKey: String {
        switch self {
        case .binance: return "binance"
        case .bitcoin: return "bitcoin"
        case .bitcoinCash: return "bitcoinCash"
        case .cardano: return "cardano"
        case .ducatus: return "ducatus"
        case .ethereum: return "ethereum"
        case .ethereumClassic: return "ethereumClassic"
        case .litecoin: return "litecoin"
        case .rsk: return "rsk"
        case .stellar: return "stellar"
        case .tezos: return "tezos"
        case .xrp: return "xrp"
        case .dogecoin: return "dogecoin"
        case .bsc: return "bsc"
        case .polygon: return "polygon"
        case .avalanche: return "avalanche"
        case .solana: return "solana"
        case .fantom: return "fantom"
        case .polkadot: return "polkadot"
        case .kusama: return "kusama"
        case .azero: return "aleph-zero"
        case .tron: return "tron"
        case .arbitrum: return "arbitrum"
        case .dash: return "dash"
        case .gnosis: return "xdai"
        case .optimism: return "optimism"
        case .ethereumPoW: return "ethereum-pow-iou"
        case .disChain: return "ethereumfair" // keep existing key for compatibility
        case .ton: return "ton"
        case .kava: return "kava"
        case .kaspa: return "kaspa"
        case .ravencoin: return "ravencoin"
        case .cosmos: return "cosmos-hub"
        case .terraV1: return "terra"
        case .terraV2: return "terra-2"
        case .cronos: return "cronos"
        case .telos: return "telos"
        case .octa: return "octaspace"
        case .chia: return "chia"
        case .near: return "near"
        case .decimal: return "decimal"
        case .veChain: return "vechain"
        case .xdc: return "xdc"
        case .algorand: return "algorand"
        case .shibarium: return "shibarium"
        case .aptos: return "aptos"
        case .hedera: return "hedera"
        case .areon: return "areon-network"
        case .playa3ullGames: return "playa3ull-games"
        case .pulsechain: return "pulsechain"
        case .aurora: return "aurora"
        case .manta: return "manta-pacific"
        case .zkSync: return "zksync"
        case .moonbeam: return "moonbeam"
        case .polygonZkEVM: return "polygon-zkevm"
        case .moonriver: return "moonriver"
        case .mantle: return "mantle"
        case .flare: return "flare"
        case .taraxa: return "taraxa"
        case .radiant: return "radiant"
        case .base: return "base"
        case .joystream: return "joystream"
        case .bittensor: return "bittensor"
        case .koinos: return "koinos"
        case .internetComputer: return "internet-computer"
        case .cyber: return "cyber"
        case .blast: return "blast"
        case .sui: return "sui"
        case .filecoin: return "filecoin"
        case .sei: return "sei"
        case .seiEvm: return "sei-v2"
        case .gonka: return "gonka"
        case .energyWebEVM: return "energyWebEVM"
        case .energyWebX: return "energyWebX"
        case .core: return "core"
        case .canxium: return "canxium"
        case .casper: return "casper-network"
        case .chiliz: return "chiliz"
        case .xodex: return "xodex"
        case .clore: return "clore-ai"
        case .fact0rn: return "fact0rn"
        case .odysseyChain: return "dione"
        case .bitrock: return "bitrock"
        case .apeChain: return "apechain"
        case .sonic: return "sonic"
        case .alephium: return "alephium"
        case .vanar: return "vanar-chain"
        case .zkLinkNova: return "zklink"
        case .pepecoin: return "pepecoin"
        case .hyperliquidEVM: return "hyperliquid"
        case .quai: return "quai-network"
        case .scroll: return "scroll"
        case .linea: return "linea"
        case .monad: return "monad"
        case .igra: return "igra"
        case .robinhood: return "robinhood"
        case .arbitrumNova: return "arbitrum-nova"
        case .plasma: return "plasma"
        case .adi: return "adi-token"
        case .electroneum: return "electroneum"
        case .arc: return "arc"
        case .publicMasterpiece: return "public-masterpiece"
        case .onyx: return "onyx"
        case .zeniq: return "zeniq"
        case .katana: return "katana"
        case .xLayer: return "x-layer"
        case .ink: return "ink"
        }
    }

    enum Keys: CodingKey {
        case key
        case testnet
        case curve
        case extended
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: Keys.self)
        let key = try container.decode(String.self, forKey: Keys.key)
        let curveString = try container.decode(String.self, forKey: Keys.curve)
        let isTestnet = try container.decodeIfPresent(Bool.self, forKey: Keys.testnet) ?? false

        guard let curve = EllipticCurve(rawValue: curveString) else {
            throw BlockchainSdkError.decodingFailed
        }

        switch key {
        case "bitcoin": self = .bitcoin(testnet: isTestnet)
        case "stellar": self = .stellar(curve: curve, testnet: isTestnet)
        case "ethereum": self = .ethereum(testnet: isTestnet)
        case "ethereumClassic": self = .ethereumClassic(testnet: isTestnet)
        case "litecoin": self = .litecoin
        case "rsk": self = .rsk
        case "bitcoinCash": self = .bitcoinCash
        case "binance": self = .binance(testnet: isTestnet)
        case "cardano":
            let extended = try container.decodeIfPresent(Bool.self, forKey: Keys.extended)
            self = .cardano(extended: extended ?? false)
        case "xrp": self = .xrp(curve: curve)
        case "ducatus": self = .ducatus
        case "tezos": self = .tezos(curve: curve)
        case "dogecoin": self = .dogecoin
        case "bsc": self = .bsc(testnet: isTestnet)
        case "polygon", "matic": self = .polygon(testnet: isTestnet)
        case "avalanche": self = .avalanche(testnet: isTestnet)
        case "solana": self = .solana(curve: curve, testnet: isTestnet)
        case "fantom": self = .fantom(testnet: isTestnet)
        case "polkadot": self = .polkadot(curve: curve, testnet: isTestnet)
        case "kusama": self = .kusama(curve: curve)
        case "aleph-zero": self = .azero(curve: curve, testnet: isTestnet)
        case "tron": self = .tron(testnet: isTestnet)
        case "arbitrum": self = .arbitrum(testnet: isTestnet)
        case "dash": self = .dash(testnet: isTestnet)
        case "xdai": self = .gnosis
        case "optimism": self = .optimism(testnet: isTestnet)
        case "ethereum-pow-iou": self = .ethereumPoW(testnet: isTestnet)
        case "ethereumfair", "dischain": self = .disChain
        case "ton": self = .ton(curve: curve, testnet: isTestnet)
        case "kava": self = .kava(testnet: isTestnet)
        case "kaspa": self = .kaspa(testnet: isTestnet)
        case "ravencoin": self = .ravencoin(testnet: isTestnet)
        case "cosmos-hub": self = .cosmos(testnet: isTestnet)
        case "terra": self = .terraV1
        case "terra-2": self = .terraV2
        case "cronos": self = .cronos
        case "telos": self = .telos(testnet: isTestnet)
        case "octaspace": self = .octa
        case "chia": self = .chia(testnet: isTestnet)
        case "near": self = .near(curve: curve, testnet: isTestnet)
        case "decimal": self = .decimal(testnet: isTestnet)
        case "vechain": self = .veChain(testnet: isTestnet)
        case "xdc": self = .xdc(testnet: isTestnet)
        case "algorand": self = .algorand(curve: curve, testnet: isTestnet)
        case "shibarium": self = .shibarium(testnet: isTestnet)
        case "aptos": self = .aptos(curve: curve, testnet: isTestnet)
        case "hedera": self = .hedera(curve: curve, testnet: isTestnet)
        case "areon-network": self = .areon(testnet: isTestnet)
        case "playa3ull-games": self = .playa3ullGames
        case "pulsechain": self = .pulsechain(testnet: isTestnet)
        case "aurora": self = .aurora(testnet: isTestnet)
        case "manta-pacific": self = .manta(testnet: isTestnet)
        case "zksync": self = .zkSync(testnet: isTestnet)
        case "moonbeam": self = .moonbeam(testnet: isTestnet)
        case "polygon-zkevm": self = .polygonZkEVM(testnet: isTestnet)
        case "moonriver": self = .moonriver(testnet: isTestnet)
        case "mantle": self = .mantle(testnet: isTestnet)
        case "flare": self = .flare(testnet: isTestnet)
        case "taraxa": self = .taraxa(testnet: isTestnet)
        case "radiant": self = .radiant(testnet: isTestnet)
        case "base": self = .base(testnet: isTestnet)
        case "joystream": self = .joystream(curve: curve)
        case "bittensor": self = .bittensor(curve: curve)
        case "koinos": self = .koinos(testnet: isTestnet)
        case "internet-computer": self = .internetComputer
        case "cyber": self = .cyber(testnet: isTestnet)
        case "blast": self = .blast(testnet: isTestnet)
        case "sui": self = .sui(curve: curve, testnet: isTestnet)
        case "filecoin": self = .filecoin
        case "sei": self = .sei(testnet: isTestnet)
        case "sei-v2": self = .seiEvm(testnet: isTestnet)
        case "gonka": self = .gonka(testnet: isTestnet)
        case "energyWebEVM": self = .energyWebEVM(testnet: isTestnet)
        case "energyWebX": self = .energyWebX(curve: curve)
        case "core": self = .core(testnet: isTestnet)
        case "canxium": self = .canxium
        case "casper-network": self = .casper(curve: curve, testnet: isTestnet)
        case "chiliz": self = .chiliz(testnet: isTestnet)
        case "xodex": self = .xodex
        case "clore-ai": self = .clore
        case "fact0rn": self = .fact0rn
        case "dione": self = .odysseyChain(testnet: isTestnet)
        case "bitrock": self = .bitrock(testnet: isTestnet)
        case "apechain": self = .apeChain(testnet: isTestnet)
        case "sonic": self = .sonic(testnet: isTestnet)
        case "alephium": self = .alephium(testnet: isTestnet)
        case "vanar-chain": self = .vanar(testnet: isTestnet)
        case "zklink": self = .zkLinkNova(testnet: isTestnet)
        case "pepecoin": self = .pepecoin(testnet: isTestnet)
        case "hyperliquid": self = .hyperliquidEVM(testnet: isTestnet)
        case "quai-network": self = .quai(testnet: isTestnet)
        case "scroll": self = .scroll(testnet: isTestnet)
        case "linea": self = .linea(testnet: isTestnet)
        case "monad": self = .monad(testnet: isTestnet)
        case "igra": self = .igra(testnet: isTestnet)
        case "robinhood": self = .robinhood(testnet: isTestnet)
        case "arbitrum-nova": self = .arbitrumNova
        case "plasma": self = .plasma(testnet: isTestnet)
        case "adi-token": self = .adi(testnet: isTestnet)
        case "electroneum": self = .electroneum(testnet: isTestnet)
        case "arc": self = .arc(testnet: isTestnet)
        case "public-masterpiece": self = .publicMasterpiece
        case "onyx": self = .onyx(testnet: isTestnet)
        case "zeniq": self = .zeniq
        case "katana": self = .katana(testnet: isTestnet)
        case "x-layer": self = .xLayer(testnet: isTestnet)
        case "ink": self = .ink(testnet: isTestnet)
        default:
            throw BlockchainSdkError.decodingFailed
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: Keys.self)
        try container.encode(codingKey, forKey: Keys.key)
        try container.encode(curve.rawValue, forKey: Keys.curve)
        try container.encode(isTestnet, forKey: Keys.testnet)

        if case .cardano(let extended) = self {
            try container.encode(extended, forKey: Keys.extended)
        }
    }
}

// MARK: - Helpers

@available(iOS 13.0, *)
public extension Blockchain {
    var decimalValue: Decimal {
        return pow(Decimal(10), decimalCount)
    }

    var minimumValue: Decimal {
        1 / decimalValue
    }
}

// MARK: - Card's factory

@available(iOS 13.0, *)
public extension Blockchain {
    static func from(blockchainName: String, curve: EllipticCurve) -> Blockchain? {
        let testnetAttribute = "/test"
        let isTestnet = blockchainName.contains(testnetAttribute)
        let cleanName = blockchainName.remove(testnetAttribute).lowercased()
        switch cleanName {
        case "btc": return .bitcoin(testnet: isTestnet)
        case "xlm", "asset", "xlm-tag": return .stellar(curve: curve, testnet: isTestnet)
        case "eth", "token", "nfttoken": return .ethereum(testnet: isTestnet)
        case "ltc": return .litecoin
        case "rsk", "rsktoken": return .rsk
        case "bch": return .bitcoinCash
        case "binance", "binanceasset": return .binance(testnet: isTestnet)
        // For old cards cardano will work like ed25519_slip0010
        case "cardano", "cardano-s": return .cardano(extended: false)
        case "xrp": return .xrp(curve: curve)
        case "duc": return .ducatus
        case "xtz": return .tezos(curve: curve)
        case "doge": return .dogecoin
        case "bsc": return .bsc(testnet: isTestnet)
        case "clore-ai": return .clore
        // DO NOT ADD new blockchains here. This is legacy code and used only for Tangem Note and cards release before 4.12 firmware
        default: return nil
        }
    }
}

// MARK: - ID

private extension Blockchain {
    func id(type: IDType) -> String {
        switch self {
        case .bitcoin: return "bitcoin"
        case .litecoin: return "litecoin"
        case .stellar: return "stellar"
        case .ethereum: return "ethereum"
        case .ethereumPoW: return "ethereum-pow-iou"
        case .disChain: return "ethereumfair" // keep existing id for compatibility
        case .ethereumClassic: return "ethereum-classic"
        case .rsk: return "rootstock"
        case .bitcoinCash: return "bitcoin-cash"
        case .binance: return "binancecoin"
        case .cardano: return "cardano"
        case .xrp:
            switch type {
            case .network: return "xrp"
            case .coin: return "ripple"
            }
        case .ducatus: return "ducatus"
        case .tezos: return "tezos"
        case .dogecoin: return "dogecoin"
        case .bsc:
            switch type {
            case .network: return "binance-smart-chain"
            case .coin: return "binancecoin"
            }
        case .polygon:
            switch type {
            case .network: return "polygon-pos"
            case .coin: return "polygon-ecosystem-token"
            }
        case .avalanche:
            switch type {
            case .network: return "avalanche"
            case .coin: return "avalanche-2"
            }
        case .solana: return "solana"
        case .fantom: return "fantom"
        case .polkadot: return "polkadot"
        case .kusama: return "kusama"
        case .azero: return "aleph-zero"
        case .tron: return "tron"
        case .arbitrum: return "arbitrum-one"
        case .dash: return "dash"
        case .gnosis: return "xdai"
        case .optimism: return "optimistic-ethereum"
        case .ton: return "the-open-network"
        case .kava: return "kava"
        case .kaspa: return "kaspa"
        case .ravencoin: return "ravencoin"
        case .cosmos: return "cosmos"
        case .terraV1:
            switch type {
            case .network: return "terra"
            case .coin: return "terra-luna"
            }
        case .terraV2:
            switch type {
            case .network: return "terra-2"
            case .coin: return "terra-luna-2"
            }
        case .cronos:
            switch type {
            case .network: return "cronos"
            case .coin: return "crypto-com-chain"
            }
        case .telos: return "telos"
        case .octa: return "octaspace"
        case .chia: return "chia"
        case .near:
            switch type {
            case .network: return "near-protocol"
            case .coin: return "near"
            }
        case .decimal:
            return "decimal"
        case .veChain:
            return "vechain"
        case .xdc:
            switch type {
            case .network: return "xdc-network"
            case .coin: return "xdce-crowd-sale"
            }
        case .algorand: return "algorand"
        case .shibarium:
            switch type {
            case .network: return "shibarium"
            case .coin: return "bone-shibaswap"
            }
        case .aptos:
            return "aptos"
        case .hedera:
            return "hedera-hashgraph"
        case .areon:
            return "areon-network"
        case .playa3ullGames:
            switch type {
            case .network: return "playa3ull-games"
            case .coin: return "playa3ull-games-2"
            }
        case .pulsechain:
            return "pulsechain"
        case .aurora:
            switch type {
            case .network: return "aurora"
            case .coin: return "aurora-ethereum"
            }
        case .manta:
            return "manta-pacific"
        case .zkSync:
            switch type {
            case .network: return "zksync"
            case .coin: return "zksync-ethereum"
            }
        case .moonbeam:
            return "moonbeam"
        case .polygonZkEVM:
            switch type {
            case .network: return "polygon-zkevm"
            case .coin: return "polygon-zkevm-ethereum"
            }
        case .moonriver:
            return "moonriver"
        case .mantle:
            return "mantle"
        case .flare:
            switch type {
            case .network: return "flare-network"
            case .coin: return "flare-networks"
            }
        case .taraxa:
            return "taraxa"
        case .radiant:
            return "radiant"
        case .base:
            switch type {
            case .network: return "base"
            case .coin: return "base-ethereum"
            }
        case .joystream:
            return "joystream"
        case .bittensor:
            return "bittensor"
        case .koinos:
            return "koinos"
        case .internetComputer:
            return "internet-computer"
        case .cyber:
            switch type {
            case .network: return "cyber"
            case .coin: return "cyber-ethereum"
            }
        case .blast:
            switch type {
            case .network: return "blast"
            case .coin: return "blast-ethereum"
            }
        case .sui:
            return "sui"
        case .filecoin:
            return "filecoin"
        case .sei:
            return "sei-network"
        case .seiEvm:
            return "sei-v2"
        case .gonka:
            return "gonka"
        case .energyWebEVM:
            switch type {
            case .network: return "energy-web-chain"
            case .coin: return "energy-web-token"
            }
        case .energyWebX:
            switch type {
            case .network: return "energy-web-x"
            case .coin: return "energy-web-token"
            }
        case .core:
            switch type {
            case .network: return "core"
            case .coin: return "coredaoorg"
            }
        case .canxium:
            return "canxium"
        case .casper:
            return "casper-network"
        case .chiliz:
            return "chiliz"
        case .xodex:
            return "xodex"
        case .clore:
            return "clore-ai"
        case .fact0rn:
            return "fact0rn"
        case .odysseyChain:
            return "dione"
        case .bitrock:
            return "bitrock"
        case .apeChain:
            switch type {
            case .network: return "apechain"
            case .coin: return "apecoin"
            }
        case .sonic:
            switch type {
            case .network: return "sonic"
            case .coin: return "sonic-3"
            }
        case .alephium:
            return "alephium"
        case .vanar:
            return "vanar-chain"
        case .zkLinkNova:
            return "zklink"
        case .pepecoin:
            switch type {
            case .network: return "pepecoin"
            case .coin: return "pepecoin-network"
            }
        case .hyperliquidEVM:
            switch type {
            case .network: return "hyperevm"
            case .coin: return "hyperliquid"
            }
        case .quai:
            return "quai-network"
        case .scroll:
            switch type {
            case .network: return "scroll"
            case .coin: return "scroll-ethereum"
            }
        case .linea:
            switch type {
            case .network: return "linea"
            case .coin: return "linea-ethereum"
            }
        case .monad:
            return "monad"
        case .igra:
            switch type {
            case .network: return "igra"
            case .coin: return "igra-bridged-kaspa"
            }
        case .robinhood:
            switch type {
            case .network: return "robinhood"
            case .coin: return "robinhood-ethereum"
            }
        case .arbitrumNova:
            switch type {
            case .network: return "arbitrum-nova"
            case .coin: return "arbitrum-nova-ethereum"
            }
        case .plasma:
            return "plasma"
        case .adi:
            return "adi-token"
        case .electroneum:
            return "electroneum"
        case .arc:
            switch type {
            case .network: return "arc"
            case .coin: return "usd-coin"
            }
        case .publicMasterpiece:
            switch type {
            case .network: return "public-masterpiece"
            case .coin: return "public-meme-token"
            }
        case .onyx:
            switch type {
            case .network: return "onyx"
            case .coin: return "chain-2"
            }
        case .zeniq:
            return "zeniq"
        case .katana:
            switch type {
            case .network: return "katana"
            case .coin: return "katana-ethereum"
            }
        case .xLayer:
            switch type {
            case .network: return "x-layer"
            case .coin: return "okb"
            }
        case .ink:
            switch type {
            case .network: return "ink"
            case .coin: return "ink-ethereum"
            }
        }
    }

    enum IDType: Hashable {
        case network
        case coin
    }
}

// MARK: - Assembly type

@available(iOS 13.0, *)
extension Blockchain {
    var assembly: WalletManagerAssembly {
        switch self {
        case .bitcoin:
            return BitcoinWalletAssembly()
        case .litecoin:
            return LitecoinWalletAssembly()
        case .dogecoin:
            return DogecoinWalletAssembly()
        case .ducatus:
            return DucatusWalletAssembly()
        case .stellar:
            return StellarWalletAssembly()
        case .ethereum,
             .ethereumClassic,
             .rsk,
             .bsc,
             .polygon,
             .avalanche,
             .fantom,
             .arbitrum,
             .gnosis,
             .ethereumPoW,
             .disChain,
             .kava,
             .cronos,
             .octa,
             .shibarium,
             .areon,
             .playa3ullGames,
             .pulsechain,
             .aurora,
             .zkSync,
             .moonbeam,
             .polygonZkEVM,
             .moonriver,
             .flare,
             .taraxa,
             .decimal,
             .xdc,
             .telos,
             .energyWebEVM,
             .core,
             .canxium,
             .chiliz,
             .xodex,
             .odysseyChain,
             .bitrock,
             .apeChain,
             .sonic,
             .vanar,
             .zkLinkNova,
             .hyperliquidEVM,
             .linea,
             .monad,
             .igra,
             .robinhood,
             .arbitrumNova,
             .plasma,
             .adi,
             .electroneum,
             .arc,
             .publicMasterpiece,
             .onyx,
             .zeniq,
             .seiEvm:
            return EthereumWalletAssembly()
        case .optimism,
             .manta,
             .base,
             .cyber,
             .blast,
             .katana,
             .xLayer,
             .ink:
            return EthereumOptimisticRollupWalletAssembly()
        case .scroll:
            return ScrollWalletAssembly()
        case .bitcoinCash:
            return BitcoinCashWalletAssembly()
        case .binance:
            return BinanceWalletAssembly()
        case .cardano:
            return CardanoWalletAssembly()
        case .xrp:
            return XRPWalletAssembly()
        case .tezos:
            return TezosWalletAssembly()
        case .solana:
            return SolanaWalletAssembly()
        case .polkadot, .kusama, .azero, .joystream, .energyWebX:
            return SubstrateWalletAssembly()
        case .tron:
            return TronWalletAssembly()
        case .dash:
            return DashWalletAssembly()
        case .ton:
            return TONWalletAssembly()
        case .kaspa:
            return KaspaWalletAssembly()
        case .ravencoin:
            return RavencoinWalletAssembly()
        case .cosmos, .terraV1, .terraV2, .sei, .gonka:
            return CosmosWalletAssembly()
        case .chia:
            return ChiaWalletAssembly()
        case .near:
            return NEARWalletAssembly()
        case .veChain:
            return VeChainWalletAssembly()
        case .algorand:
            return AlgorandWalletAssembly()
        case .aptos:
            return AptosWalletAssembly()
        case .hedera:
            return HederaWalletAssembly()
        case .radiant:
            return RadiantWalletAssembly()
        case .bittensor:
            return BittensorWalletAssembly()
        case .koinos:
            return KoinosWalletAssembly()
        case .mantle:
            return MantleWalletAssembly()
        case .internetComputer:
            return ICPWalletAssembly()
        case .sui:
            return SuiWalletAssembly()
        case .filecoin:
            return FilecoinWalletAssembly()
        case .casper:
            return CasperWalletAssembly()
        case .clore:
            return CloreWalletAssembly()
        case .fact0rn:
            return Fact0rnWalletAssembly()
        case .alephium:
            return AlephiumWalletAssembly()
        case .pepecoin:
            return PepecoinWalletAssembly()
        case .quai:
            return QuaiWalletAssembly()
        }
    }
}
