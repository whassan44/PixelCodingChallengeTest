//
//  UserListingCoordinator.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import UIKit

final class UserListingCoordinator: Coordinator {
    let navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        // Note: Coordinator can be injected in viewcontroller as well but I prefer to use callbacks from viewmodel for better testable code and reusable viewmodel
        navigationController.pushViewController(UserListingViewController(), animated: true)
    }
}
