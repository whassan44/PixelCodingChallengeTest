//
//  UserUseCaseMock.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

@testable import PixelCodingChallenge

final class UserUseCaseMock: UserUseCase {
    var response = MockDataFactory.createMockUserList()
    var shouldThrowError: Bool = false
    
    func fetchUsers(params: [String : String]) async -> Result<UserList, AppError> {
        if shouldThrowError {
            return .failure(.invalidRequest)
        }
        
        return .success(response)
    }
}
