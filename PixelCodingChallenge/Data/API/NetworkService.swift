//
//  NetworkService.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

enum APIError: Error, Equatable {
    case network(NetworkError)
    case server(statusCode: Int)
    case decodingFailed
    case invalidRequest
    case unknown
}

enum NetworkError: Error {
    case noInternet
    case timeout
    case cancelled
    case notReachable
}

protocol NetworkService {
    func process<T: Request>(_ request: T) async -> Result<T.Response, APIError>
}

final class NetworkServiceImplementation: NetworkService {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func process<T: Request>(_ request: T) async -> Result<T.Response, APIError> {
        guard let urlRequest =  request.makeURLRequest() else {
            return .failure(.invalidRequest)
        }
        
        do {
            let (data, response) = try await session.data(for: urlRequest)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                return .failure(.unknown)
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                return .failure(.server(statusCode: httpResponse.statusCode))
            }
            return decode(request, data: data)
        }
        catch {
            return .failure(mapURLError(error))
        }
    }
    
    private func decode<T: Request>(_ request: T, data: Data) -> Result<T.Response, APIError> {
        do {
            let decoded = try JSONDecoder().decode(T.Response.self, from: data)
            return .success(decoded)
        }
        catch {
            return .failure(.decodingFailed)
        }
    }
    
    private func mapURLError(_ error: Error) -> APIError {
        if let urlError = error as? URLError {
            return switch urlError.code {
            case .notConnectedToInternet: .network(.noInternet)
            case .timedOut: .network(.timeout)
            case .cancelled: .network(.cancelled)
            default: .network(.notReachable)
            }
        } else {
            return .unknown
        }
    }
}
