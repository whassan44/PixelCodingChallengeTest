//
//  UserListingViewModelTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class UserListingViewModelTests: XCTestCase {
    private let useCase = UserUseCaseMock()
    private let followPersistence = FollowPersistenceMock()
    private var viewModel: UserListingViewModel!
    private var errorMessageReceived: String?
    private var didUpdateCalled = false
    private var indexParthReceived: IndexPath?
    
    override func setUp() {
        super.setUp()
        viewModel = .init(useCase: useCase, followPersistence: followPersistence)
        viewModel.didFail = { message in
            self.errorMessageReceived = message
        }
        
        viewModel.didUpdate = {
            self.didUpdateCalled = true
        }
        
        viewModel.didUpdateRow = { indexPath in
            self.indexParthReceived = indexPath
        }
    }
    
    override func tearDown() {
        super.tearDown()
        useCase.shouldThrowError = false
        errorMessageReceived = nil
        didUpdateCalled = false
        indexParthReceived = nil
        followPersistence.reset()
    }
    
    func testLoadData_success() async {
        await viewModel.loadData()
        XCTAssertTrue(didUpdateCalled)
        XCTAssertFalse(viewModel.users.isEmpty)
    }
    
    func testLoadData_failure() async {
        useCase.shouldThrowError = true
        await viewModel.loadData()
        XCTAssertNotNil(errorMessageReceived)
        XCTAssertTrue(viewModel.users.isEmpty)
        XCTAssertEqual(errorMessageReceived, AppError.invalidRequest.message)
    }
    
    func testIsFollowing() {
        followPersistence.isFollowing = true
        XCTAssertTrue(viewModel.isFollowing(user: MockDataFactory.createMockUser()))
        
        followPersistence.isFollowing = false
        XCTAssertFalse(viewModel.isFollowing(user: MockDataFactory.createMockUser()))
    }
    
    func testToggleFollow_follow() async {
        followPersistence.isFollowing = false
        await viewModel.loadData()
        viewModel.toggleFollow(indexPath: .init(row: 0, section: 0))
        
        XCTAssertTrue(followPersistence.followCalled)
        XCTAssertEqual(indexParthReceived?.row, 0)
    }
    
    func testToggleFollow_unfollow() async {
        followPersistence.isFollowing = true
        await viewModel.loadData()
        viewModel.toggleFollow(indexPath: .init(row: 0, section: 0))
        
        XCTAssertTrue(followPersistence.unfollowCalled)
        XCTAssertEqual(indexParthReceived?.row, 0)
    }
    
}
