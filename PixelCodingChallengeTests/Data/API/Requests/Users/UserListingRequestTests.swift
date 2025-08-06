//
//  UserListingRequestTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class UserListingRequestTests: XCTestCase {
    
    func testPath() {
        let request = UserListingRequest(parameters: [:])
        let path = request.path
        XCTAssertEqual(path, "/2.2/users")
    }
    
    func testQueryItems() {
        let parameters = ["page": "1"]
        let request = UserListingRequest(parameters: parameters)
        let queryItems = request.queryItems
        XCTAssertEqual(queryItems?.count, 1)
        XCTAssertEqual(queryItems?.first?.name, "page")
    }
}
