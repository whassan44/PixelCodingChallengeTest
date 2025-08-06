//
//  AppCoordinator.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import UIKit

// Note: Keeping it simple without having child coordinator for now as challenge needs just two screens. Can modifiy it accordingly for complex flow hierarchy by adding both presentation and push method with callback
protocol Coordinator {
    var navigationController: UINavigationController { get }
    func start()
}

final class AppCoordinator: Coordinator {
    private let window: UIWindow?
    let navigationController: UINavigationController
    private var userListingCoordinator: UserListingCoordinator?
    
    init(window: UIWindow?, navigationController: UINavigationController = .init()) {
        self.window = window
        self.navigationController = navigationController
    }
    
    func start() {
        window?.rootViewController = navigationController
        userListingCoordinator = UserListingCoordinator(navigationController: navigationController)
        userListingCoordinator?.start()
        window?.makeKeyAndVisible()
    }
}
