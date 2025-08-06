//
//  UIImageExtensionTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class UIImageExtensionTests: XCTestCase {
    func testResized() {
        var image = UIImage(systemName: "photo")
        image = image?.resized(to: .init(width: 10, height: 10))
        XCTAssertEqual(image?.size, .init(width: 10, height: 10))
    }
}
