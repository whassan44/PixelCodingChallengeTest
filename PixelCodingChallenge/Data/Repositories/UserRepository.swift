//
//  UserRepository.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

protocol UserRepository {
    func fetchUsers(parameters: [String: String]) async -> Result<UserListResponse, APIError>
}

struct UserRepositoryImpl: UserRepository {
    private let networkService: NetworkService
    
    init(networkService: NetworkService = NetworkServiceImplementation()) {
        self.networkService = networkService
    }
    
    func fetchUsers(parameters: [String: String]) async -> Result<UserListResponse, APIError> {
        let request = UserListingRequest(parameters: parameters)
        let result = await networkService.process(request)
        return result
    }
}
