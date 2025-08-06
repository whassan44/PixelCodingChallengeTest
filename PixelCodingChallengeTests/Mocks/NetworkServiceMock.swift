//
//  NetworkServiceMock.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

@testable import PixelCodingChallenge

final class NetworkServiceMock: NetworkService {
    var shouldReturnError = false
    var response: Any?
    func process<T: Request>(_ request: T) async -> Result<T.Response, APIError> {
        if shouldReturnError {
            return .failure(.invalidRequest)
        }
        
        guard let response = response as? T.Response else {
            fatalError("Mocked response is not of type \(T.self)")
        }
        return .success(response)
    }
}
