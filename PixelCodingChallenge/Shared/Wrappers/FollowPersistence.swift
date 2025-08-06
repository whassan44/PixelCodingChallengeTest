//
//  FollowPersistence.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

protocol KeyValueStore {
    func set(_ value: Any?, forKey defaultName: String)
    func object(forKey defaultName: String) -> Any?
    func array(forKey defaultName: String) -> [Any]?
    func dictionary(forKey defaultName: String) -> [String: Any]?
    func removeObject(forKey defaultName: String)
}

extension UserDefaults: KeyValueStore {}

protocol FollowPersistence {
    func isFollowing(userID: Int) -> Bool
    func follow(userID: Int)
    func unfollow(userID: Int)
}

// TODOs: As we have only 20 users for now, so storing follow/unfollow data in userdefaults but for scalability, need to use file or database storage.
final class FollowPersistenceImpl: FollowPersistence {
    private let store: KeyValueStore
    private let key = "followedUserIDs"
    private var allIDs: Set<Int> = []
    
    init(store: KeyValueStore = UserDefaults.standard) {
        self.store = store
    }
    
    private func loadAllIDs() {
        if let array = store.array(forKey: key) as? [Int] {
            allIDs = Set(array)
        }
    }
    
    func isFollowing(userID: Int) -> Bool {
        allIDs.contains(userID)
    }
    
    func follow(userID: Int) {
        allIDs.insert(userID)
        store.set(Array(allIDs), forKey: key)
    }
    
    func unfollow(userID: Int) {
        allIDs.remove(userID)
        store.set(Array(allIDs), forKey: key)
    }
}
