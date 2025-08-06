//
//  UserCell.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import UIKit

final class UserCell: UITableViewCell {
    private var imageTask: Task<Void, Never>?
    private var currentImageURL: String?

    private let profileImageView: UIImageView = {
        let iv = UIImageView()
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.layer.cornerRadius = 24
        iv.clipsToBounds = true
        iv.contentMode = .scaleAspectFill
        return iv
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let reputationLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .gray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let followButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle(String(localized: "Follow"), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        return button
    }()

    var onFollowToggle: (() -> Void)?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        imageTask = nil
        currentImageURL = nil
        profileImageView.image = UIImage(named: "placeholder")
    }

    func configure(with user: User, isFollowing: Bool) {
        nameLabel.text = user.name
        reputationLabel.text = String(localized: "Reputation: \(user.reputation)")
        followButton.setTitle(isFollowing ? String(localized: "Unfollow") : String(localized: "Follow"), for: .normal)
        followButton.setTitleColor(isFollowing ? .systemRed : .systemBlue, for: .normal)
        profileImageView.image = UIImage(named: "placeholder_profile")
        currentImageURL = user.profileImageURLString
        let targetSize = CGSize(width: 60, height: 60)
        
        imageTask = Task { [weak self] in
            guard let self = self else { return }
            
            if let image = await ImageLoader.shared.load(user.profileImageURLString, size: targetSize) {
                if self.currentImageURL == user.profileImageURLString {
                    await MainActor.run {
                        self.profileImageView.image = image
                    }
                }
            }
        }
    }
    
    func cancelImageLoading() {
        imageTask?.cancel()
        imageTask = nil
    }
}

extension UserCell {
    func setupViews() {
        contentView.addSubview(profileImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(reputationLabel)
        contentView.addSubview(followButton)

        followButton.addTarget(self, action: #selector(followButtonTapped), for: .touchUpInside)
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([
            profileImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            profileImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            profileImageView.widthAnchor.constraint(equalToConstant: 48),
            profileImageView.heightAnchor.constraint(equalToConstant: 48),

            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: profileImageView.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(lessThanOrEqualTo: followButton.leadingAnchor, constant: -8),

            reputationLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            reputationLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            reputationLabel.trailingAnchor.constraint(lessThanOrEqualTo: followButton.leadingAnchor, constant: -8),
            reputationLabel.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12),

            followButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            followButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            followButton.heightAnchor.constraint(equalToConstant: 30),
            followButton.widthAnchor.constraint(greaterThanOrEqualToConstant: 60)
        ])
    }

    @objc func followButtonTapped() {
        onFollowToggle?()
    }
}
