//
//  FollowPersistenceMock.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

@testable import PixelCodingChallenge

final class FollowPersistenceMock: FollowPersistence {
    var isFollowing = false
    var followCalled = false
    var unfollowCalled = false
    func isFollowing(userID: Int) -> Bool {
        isFollowing
    }
    
    func follow(userID: Int) {
        followCalled = true
    }
    
    func unfollow(userID: Int) {
        unfollowCalled = true
    }
    
    func reset() {
        isFollowing = false
        followCalled = false
        unfollowCalled = false
    }
    
}
