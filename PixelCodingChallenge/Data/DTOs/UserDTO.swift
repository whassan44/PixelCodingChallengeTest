//
//  UserDTO.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

struct UserDTO: Decodable {
    let user_id: Int
    let display_name: String
    let reputation: Int
    let profile_image: String

    func toDomain() -> User {
        .init(
            id: user_id,
            name: display_name,
            reputation: reputation,
            profileImageURLString: profile_image
        )
    }
}

struct UserListResponse: Decodable {
    let items: [UserDTO]
    let hasMore: Bool
    let totalResults: Int
    let remainingResults: Int

    enum CodingKeys: String, CodingKey {
        case items
        case hasMore = "has_more"
        case totalResults = "quota_max"
        case remainingResults = "quota_remaining"
    }
    
    func toDomain() -> UserList {
        .init(users: items.map{ $0.toDomain() }, nextPageAvailable: hasMore, totalResults: totalResults, remainingResults: remainingResults)
    }
}
