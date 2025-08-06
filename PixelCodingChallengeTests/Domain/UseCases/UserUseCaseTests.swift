//
//  UserUseCaseTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class UserUseCaseTests: XCTestCase {
    private let repository = UserRepositoryMock()
    private var useCase: UserUseCaseImpl!
    
    override func setUp() {
        super.setUp()
        useCase = UserUseCaseImpl(repository: repository)
    }
    
    override func tearDown() {
        super.tearDown()
        repository.shouldThrowError = false
    }
    
    func testFetchUsers_success() async {
        let result = await useCase.fetchUsers(params: [:])
        
        guard case .success(let userList) = result else {
            return XCTFail("Expected success, got \(result)")
        }
        
        XCTAssertEqual(userList.nextPageAvailable, true)
        XCTAssertEqual(userList.users.count, 1)
    }
    
    func testFetchUsers_failure() async {
        repository.shouldThrowError = true
        let result = await useCase.fetchUsers(params: [:])
        
        guard case .failure(let error) = result else {
            return XCTFail("Expected failure, got \(result)")
        }
        
        XCTAssertEqual(error, .invalidRequest)
    }
}
