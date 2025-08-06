//
//  ImageLoader.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import UIKit

actor ImageTaskManager {
    private var tasks: [String: Task<UIImage?, Never>] = [:]

    func task(for key: String) -> Task<UIImage?, Never>? {
        tasks[key]
    }

    func set(_ task: Task<UIImage?, Never>, for key: String) {
        tasks[key] = task
    }

    func remove(_ key: String) {
        tasks[key] = nil
    }

    func cancel(_ key: String) {
        tasks[key]?.cancel()
        tasks[key] = nil
    }

    func cancelAll() {
        tasks.values.forEach { $0.cancel() }
        tasks.removeAll()
    }
}

final class ImageLoader {
    static let shared = ImageLoader()

    private let cache = NSCache<NSString, UIImage>()
    private let session: URLSession
    private let taskManager = ImageTaskManager()

    private init(session: URLSession = .shared) {
        self.session = session
    }

    func load(_ urlString: String, size: CGSize) async -> UIImage? {
        let key = "\(urlString)_\(Int(size.width))x\(Int(size.height))"

        if let cachedImage = cache.object(forKey: NSString(string: key)) {
            return cachedImage
        }

        if let existingTask = await taskManager.task(for: key) {
            return await existingTask.value
        }

        let task = Task { [weak self] () -> UIImage? in
            defer { Task { await self?.taskManager.remove(key) } }

            guard
                let self,
                let url = URL(string: urlString),
                let (data, _) = try? await session.data(from: url),
                let image = UIImage(data: data)
            else { return nil }

            let resized = image.resized(to: size)
            self.cache.setObject(image, forKey: NSString(string: key))
            return resized
        }

        await taskManager.set(task, for: key)
        return await task.value
    }

    func cancel(_ urlString: String, size: CGSize) {
        let key = "\(urlString)_\(Int(size.width))x\(Int(size.height))"
        Task { await taskManager.cancel(key) }
    }
}
