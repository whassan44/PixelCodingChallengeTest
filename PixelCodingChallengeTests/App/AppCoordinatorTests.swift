//
//  AppCoordinatorTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class AppCoordinatorTests: XCTestCase {
    private let mockNavigationController = UINavigationControllerMock()
    func testStart() {
        let coordinator = AppCoordinator(window: UIWindow(), navigationController: mockNavigationController)
        coordinator.start()
        
        XCTAssertTrue(mockNavigationController.didPushViewController)
        XCTAssertTrue(mockNavigationController.pushedViewController is UserListingViewController)
    }
}
