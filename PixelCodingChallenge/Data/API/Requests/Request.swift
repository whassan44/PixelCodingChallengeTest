//
//  Request.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

enum Endpoint: String {
    case userList = "/2.2/users"
}

protocol Request {
    associatedtype Response: Decodable

    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String] { get }
    var queryItems: [URLQueryItem]? { get }
    var body: Data? { get }
}

extension Request {
    var commonHeaders: [String: String] {
        ["Content-Type": "application/json"]
    }
    
    var headers: [String: String] {
        commonHeaders
    }
    var method: HTTPMethod { .get }
    var queryItems: [URLQueryItem]? { nil }
    var body: Data? { nil }

    func makeURLRequest() -> URLRequest? {
        var urlComponent = URLComponents()
        urlComponent.scheme = scheme
        urlComponent.host = host
        urlComponent.path = path
        urlComponent.queryItems = queryItems
        
        guard let url = urlComponent.url else { return nil }
        
        var apiRequest = URLRequest(url: url)
        apiRequest.httpMethod = method.rawValue
        headers.forEach { apiRequest.addValue($0.value, forHTTPHeaderField: $0.key) }
        apiRequest.httpBody = body
        
        return apiRequest
    }
    
    var host: String {
        // TODO: This can be further refined based on environment like dev, staging, production
        "api.stackexchange.com"
    }
    
    var scheme: String {
        // TODO: This can be further refined if required based on environment like dev, staging, production
        "http"
    }
}

