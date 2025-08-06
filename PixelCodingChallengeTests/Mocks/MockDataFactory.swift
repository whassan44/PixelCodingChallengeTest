//
//  MockDataFactory.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

@testable import PixelCodingChallenge

enum MockDataFactory {
    
    static func createMockUserListResponse(hasMore: Bool = true) -> UserListResponse {
        .init(items: [createMockUserDTO()], hasMore: hasMore, totalResults: 100, remainingResults: 80)
    }
    
    static func createMockUserList() -> UserList {
        createMockUserListResponse().toDomain()
    }
    
    static func createMockUserDTO() -> UserDTO {
        .init(user_id: 123, display_name: "test name", reputation: 123, profile_image: "https://example.com/avatar.png")
    }
    
    static func createMockUser() -> User {
        User(id: 123, name: "test name", reputation: 123, profileImageURLString: "https://example.com/avatar.png")
    }
}
