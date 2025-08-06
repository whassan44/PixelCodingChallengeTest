//
//  LoadingView.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import UIKit

final class LoadingView: UIView {
    // TODO: Can be customized for different type of loading
    private let spinner = UIActivityIndicatorView(style: .large)

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setup() {
        backgroundColor = UIColor.black.withAlphaComponent(0.3)
        spinner.startAnimating()

        addSubview(spinner)
        spinner.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            spinner.centerXAnchor.constraint(equalTo: centerXAnchor),
            spinner.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
    // TODO: Accessibility can be setup here for loading by passing required model
    }
    
    func stop() {
        isHidden = true
        spinner.stopAnimating()
    }
    
    func start() {
        isHidden = false
        spinner.startAnimating()
    }
}

