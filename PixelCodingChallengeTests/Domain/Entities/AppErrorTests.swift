//
//  AppErrorTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class AppErrorTests: XCTestCase {
    func testTitle() {
        // TODO: All cases can be added if required
        XCTAssertEqual(AppError.decodingFailed.title, "Error!")
    }
    
    func testMessage() {
        // TODO: All cases can be added if required
        XCTAssertEqual(AppError.decodingFailed.message, "Something went wrong! Please try again.")
    }
    
    func testMap() {
        XCTAssertEqual(AppError.map(from: .decodingFailed), .decodingFailed)
        XCTAssertEqual(AppError.map(from: .unknown), .unknown)
        XCTAssertEqual(AppError.map(from: .invalidRequest), .invalidRequest)
        XCTAssertEqual(AppError.map(from: .network(.noInternet)), .network(.noInternet))
    }
}

