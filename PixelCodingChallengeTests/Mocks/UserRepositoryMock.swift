//
//  UserRepositoryMock.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

@testable import PixelCodingChallenge

final class UserRepositoryMock: UserRepository {
    var response = MockDataFactory.createMockUserListResponse()
    var shouldThrowError: Bool = false
    func fetchUsers(parameters: [String : String]) async -> Result<UserListResponse, APIError> {
        if shouldThrowError {
            return .failure(.invalidRequest)
        }
        
        return .success(response)
    }
    

}
