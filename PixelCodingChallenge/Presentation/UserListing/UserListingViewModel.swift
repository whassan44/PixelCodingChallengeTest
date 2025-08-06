//
//  UserListingViewModel.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

final class UserListingViewModel {
    private let useCase: UserUseCase
    private let followPersistence: FollowPersistence
    private var nextPageAvailable: Bool = false
    private var remainingResults: Int = 0
    private var currentPage: Int = 1

    var users: [User] = []
    var didUpdate: (() -> Void)?
    var didUpdateRow: ((IndexPath) -> Void)?
    var didFail: ((String) -> Void)?

    init(useCase: UserUseCase = UserUseCaseImpl(),
         followPersistence: FollowPersistence = FollowPersistenceImpl()) {
        self.useCase = useCase
        self.followPersistence = followPersistence
    }

    func loadData() async {
        let result = await useCase.fetchUsers(params: queryParams)
        
        switch result {
        case .success(let usersResponse): handleSuccess(response: usersResponse)
        case .failure(let error):
            didFail?(error.message)
        }
    }
    
    // TODOs: Pagination functionality can be added based on next page and remaining results, leaving it for now as it was not part of requirement

    func isFollowing(user: User) -> Bool {
        followPersistence.isFollowing(userID: user.id)
    }

    func toggleFollow(indexPath: IndexPath) {
        let user = users[indexPath.row]
        if isFollowing(user: user) {
            followPersistence.unfollow(userID: user.id)
        } else {
            followPersistence.follow(userID: user.id)
        }
        didUpdateRow?(indexPath)
    }
}

private extension UserListingViewModel {
    var queryParams: [String: String] {
        [
            "pagesize": "20",
            "order": "desc",
            "sort": "reputation",
            "site": "stackoverflow",
            "page": "\(currentPage)"
        ]
    }
    
    func handleSuccess(response: UserList) {
        nextPageAvailable = response.nextPageAvailable
        remainingResults = response.remainingResults
        users += response.users // Appending into users in case need to implement pagination for enhancement
        didUpdate?()
    }
}
