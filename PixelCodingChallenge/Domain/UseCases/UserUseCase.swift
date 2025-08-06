//
//  UserUseCase.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

protocol UserUseCase {
    func fetchUsers(params: [String: String]) async -> Result<UserList, AppError>
}

struct UserUseCaseImpl: UserUseCase {
    private let repository: UserRepository

    init(repository: UserRepository = UserRepositoryImpl()) {
        self.repository = repository
    }
    
    func fetchUsers(params: [String: String]) async -> Result<UserList, AppError> {
        let result = await repository.fetchUsers(parameters: params)
        return switch result {
        case .success(let userListResponse): .success(userListResponse.toDomain())
        case .failure(let error): .failure(AppError.map(from: error))
        }
    }
}
