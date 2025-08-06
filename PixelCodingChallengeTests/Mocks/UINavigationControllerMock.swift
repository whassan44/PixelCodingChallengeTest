//
//  UINavigationControllerMock.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import UIKit

final class UINavigationControllerMock: UINavigationController {
    var didPushViewController: Bool = false
    var pushedViewController: UIViewController?
    
    override func pushViewController(_ viewController: UIViewController, animated: Bool) {
        didPushViewController = true
        pushedViewController = viewController
        super.pushViewController(viewController, animated: false)
    }
}
