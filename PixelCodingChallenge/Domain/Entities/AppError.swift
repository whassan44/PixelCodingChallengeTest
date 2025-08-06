//
//  AppError.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

enum AppError: Error, Equatable {
    case network(NetworkError)
    case server(Int)
    case invalidRequest
    case decodingFailed
    case unknown
    
    var title: String {
        // TODO: Switch case can be applied for custom error title based on business requirement, for now using generic title
        "Error!"
    }
    
    var message: String {
        // TODO: Switch case can be applied for custom error message based on business requirement, for now using generic message
        "Something went wrong! Please try again."
    }
}

extension AppError {
    static func map(from error: APIError) -> AppError {
        return switch error {
        case .network(let error): .network(error)
        case .server(let statusCode): .server(statusCode)
        case .invalidRequest: .invalidRequest
        case .decodingFailed: .decodingFailed
        default: .unknown
        }
    }
}
