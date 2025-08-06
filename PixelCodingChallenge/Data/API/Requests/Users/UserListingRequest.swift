//
//  UserListingRequest.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

struct UserListingRequest: Request {
    typealias Response = UserListResponse
    private let parameters: [String: String]
    
    init(parameters: [String: String]) {
        self.parameters = parameters
    }
    
    var path: String {
        Endpoint.userList.rawValue
    }
    
    var queryItems: [URLQueryItem]? {
        parameters.map { URLQueryItem(name: $0.key, value: $0.value) }
    }
}

