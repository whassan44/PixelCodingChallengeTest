//
//  UserDTOTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class UserDTOTests: XCTestCase {
    
    func testToDomain() {
        let userDTO = UserDTO(user_id: 123, display_name: "Test name", reputation: 2345, profile_image: "test.com?abc.png")
        
        let userDomain = userDTO.toDomain()
        
        XCTAssertEqual(userDomain.id, 123)
        XCTAssertEqual(userDomain.name, "Test name")
        XCTAssertEqual(userDomain.profileImageURLString, "test.com?abc.png")
    }
}
