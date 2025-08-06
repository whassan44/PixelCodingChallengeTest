//
//  ImageTaskManagerTests.swift
//  PixelCodingChallengeTests
//
//  Created by Waseem Hassen on 04/08/2025.
//

import XCTest
@testable import PixelCodingChallenge

final class ImageTaskManagerTests: XCTestCase {
    private var taskManager: ImageTaskManager!
    
    override func setUp()  {
        super.setUp()
        taskManager = ImageTaskManager()
    }
    
    override func tearDown() async throws {
        try await super.tearDown()
        await taskManager.cancelAll()
    }
    
    func testSetAndGetTask() async {
        let key = "testKey"
        let task = Task { UIImage(systemName: "star") }
        
        await taskManager.set(task, for: key)
        let fetched = await taskManager.task(for: key)
        
        XCTAssertNotNil(fetched)
        let image = await fetched?.value
        XCTAssertNotNil(image)
    }
    
    func testRemoveTask() async {
        let key = "toRemove"
        let task = Task { UIImage(systemName: "star") }
        
        await taskManager.set(task, for: key)
        await taskManager.remove(key)
        let result = await taskManager.task(for: key)
        
        XCTAssertNil(result)
    }
    
    func testCancelTask() async {
        let key = "toCancel"
        let task = Task<UIImage?, Never> {
            return UIImage(systemName: "star")
        }
        
        await taskManager.set(task, for: key)
        await taskManager.cancel(key)
        
        let result = await taskManager.task(for: key)
        XCTAssertNil(result)
        XCTAssertTrue(task.isCancelled)
    }
    
    func testCancelAllTasks() async {
        let keys = ["key1", "key2"]
        for key in keys {
            let task = Task<UIImage?, Never> {
                return UIImage(systemName: "star")
            }
            await taskManager.set(task, for: key)
        }
        
        await taskManager.cancelAll()
        
        for key in keys {
            let task = await taskManager.task(for: key)
            XCTAssertNil(task)
        }
    }
}
