//
//  UIImageExtension.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 04/08/2025.
//

import UIKit

extension UIImage {
    func resized(to targetSize: CGSize = .init(width: 120, height: 120)) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: targetSize)
        return renderer.image { _ in
            self.draw(in: CGRect(origin: .zero, size: targetSize))
        }
    }
}
