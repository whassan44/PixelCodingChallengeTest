//
//  UserRepositoryTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class UserRepositoryTests: XCTestCase {
    private let networkService = NetworkServiceMock()
    private var repository: UserRepository!
    
    override func setUp() {
        super.setUp()
        repository = UserRepositoryImpl(networkService: networkService)
    }
    
    override func tearDown() {
        super.tearDown()
        networkService.shouldReturnError = false
    }
    
    func testFetchUsers_success() async {
        let expectedUserResponse = MockDataFactory.createMockUserListResponse()
        networkService.response = expectedUserResponse
        let result = await repository.fetchUsers(parameters: [:])
        
        guard case .success(let userResponse) = result else {
            return XCTFail("Expected success, got \(result)")
        }
        
        XCTAssertEqual(userResponse.hasMore, expectedUserResponse.hasMore)
        XCTAssertEqual(userResponse.remainingResults, expectedUserResponse.remainingResults)
        XCTAssertEqual(userResponse.totalResults, expectedUserResponse.totalResults)
        XCTAssertEqual(userResponse.items.count, expectedUserResponse.items.count)
    }
    
    func testFetchUsers_failure() async {
        networkService.shouldReturnError = true
        let result = await repository.fetchUsers(parameters: [:])
        
        guard case .failure(let error) = result else {
            return XCTFail("Expected failure, got \(result)")
        }
        
        XCTAssertEqual(error, .invalidRequest)
    }
}
