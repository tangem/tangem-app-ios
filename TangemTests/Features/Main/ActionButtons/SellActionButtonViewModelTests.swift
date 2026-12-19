//
//  SellActionButtonViewModelTests.swift
//  TangemTests
//
//  Copyright © 2026 Tangem AG. All rights reserved.
//

import Combine
import Foundation
import Testing
import BlockchainSdk
import TangemFoundation
@testable import Tangem

@Suite("Main screen Transfer button")
struct SellActionButtonViewModelTests {
    @Test(
        "A failed sell service still opens the Transfer menu, because Send doesn't depend on it",
        arguments: [SellServiceState.SellServiceError.networkError, .countryNotSupported]
    )
    func failedSellServiceOpensTransferMenu(error: SellServiceState.SellServiceError) async {
        let result = await tap(sellServiceState: .failed(error))

        #expect(result.openSellCallCount == 1)
        #expect(result.alertShown == false)
        #expect(result.viewState == .idle)
    }

    @Test("An initialized sell service opens the Transfer menu")
    func initializedSellServiceOpensTransferMenu() async {
        let result = await tap(sellServiceState: .initialized)

        #expect(result.openSellCallCount == 1)
        #expect(result.alertShown == false)
    }

    @Test("While the sell service is still initializing, a tap waits instead of opening the menu")
    func initializingSellServiceWaits() async {
        let result = await tap(sellServiceState: .initializing)

        #expect(result.openSellCallCount == 0)
        #expect(result.viewState == .loading)
    }
}

// MARK: - Helpers

private extension SellActionButtonViewModelTests {
    struct TapResult {
        let openSellCallCount: Int
        let alertShown: Bool
        let viewState: ActionButtonState
    }

    func tap(sellServiceState: SellServiceState) async -> TapResult {
        await InjectedDependenciesIsolation.shared.run {
            let previousSellService = InjectedValues[\.sellService]
            InjectedValues[\.sellService] = SellServiceStub(state: sellServiceState)
            defer { InjectedValues[\.sellService] = previousSellService }

            return await MainActor.run {
                let coordinator = ActionButtonsSellFlowRoutableSpy()
                let sut = SellActionButtonViewModel(
                    model: .sell,
                    coordinator: coordinator,
                    lastButtonTapped: PassthroughSubject<ActionButtonModel, Never>(),
                    userWalletModel: UserWalletModelMock()
                )

                sut.tap()

                return TapResult(
                    openSellCallCount: coordinator.openSellCallCount,
                    alertShown: sut.alert != nil,
                    viewState: sut.viewState
                )
            }
        }
    }
}

private final class SellServiceStub: SellService {
    @Published private var state: SellServiceState

    init(state: SellServiceState) {
        self.state = state
    }

    var initializationPublisher: Published<SellServiceState>.Publisher { $state }

    func initialize() {}

    func canSell(_ currencySymbol: String, amountType: Amount.AmountType, blockchain: Blockchain) -> Bool {
        false
    }

    func getSellUrl(
        currencySymbol: String,
        amountType: Amount.AmountType,
        blockchain: Blockchain,
        walletAddress: String,
        userWalletId: UserWalletId
    ) -> URL? {
        nil
    }

    func extractSellCryptoRequest(
        from data: String,
        amountType: Amount.AmountType,
        blockchain: Blockchain,
        userWalletId: UserWalletId
    ) -> SellCryptoRequest? {
        nil
    }
}

private final class ActionButtonsSellFlowRoutableSpy: ActionButtonsSellFlowRoutable {
    private(set) var openSellCallCount = 0

    func openSell(userWalletModel: some UserWalletModel, tokenSelectorViewModel: TokenSelectorViewModel) {
        openSellCallCount += 1
    }
}
