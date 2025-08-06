//
//  UserListingViewController.swift
//  PixelCodingChallenge
//
//  Created by Waseem Hassen on 03/08/2025.
//

import UIKit

final class UserListingViewController: UIViewController {
    private var tableView = UITableView()
    private let loadingView = LoadingView()
    private let noContentLabel = UILabel()
    private let viewModel: UserListingViewModel
    
    init(viewModel: UserListingViewModel = .init()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupCallBacks()
        loadData()
    }
}

private extension UserListingViewController {
    func loadData() {
        loadingView.start()
        Task {
            await viewModel.loadData()
        }
    }
    
    func setupUI() {
        title = String(localized: "Top Users")
        view.backgroundColor = .systemBackground
        
        tableView.frame = view.bounds
        tableView.dataSource = self
        tableView.delegate = self
        // Identifier can be moved inside cell as static property
        tableView.register(UserCell.self, forCellReuseIdentifier: "UserCell")
        tableView.allowsSelection = false
        
        noContentLabel.text = String(localized: "Oops! No one is available right now")
        noContentLabel.textAlignment = .center
        noContentLabel.numberOfLines = 0
        noContentLabel.font = .systemFont(ofSize: 24)
        noContentLabel.isHidden = true
        
        [tableView, noContentLabel, loadingView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            loadingView.topAnchor.constraint(equalTo: view.topAnchor),
            loadingView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            loadingView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            noContentLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            noContentLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            noContentLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            noContentLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 50)
        ])
    }

    func setupCallBacks() {
        viewModel.didUpdate = { [weak self] in
            DispatchQueue.main.async {
                self?.loadingView.stop()
                self?.tableView.reloadData()
            }
        }

        viewModel.didFail = { [weak self] message in
            DispatchQueue.main.async {
                self?.loadingView.stop()
                self?.showError(message)
            }
        }
        
        viewModel.didUpdateRow = { [weak self] indexPath in
            self?.tableView.reloadRows(at: [indexPath], with: .automatic)
        }
    }

    // TODOs: This can be centralized with either Alert manager or extension of UIViewController
    func showError(_ message: String) {
        let alert = UIAlertController(title: String(localized: "Error"), message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: String(localized: "Cancel"), style: .default))
        alert.addAction(UIAlertAction(title: String(localized: "Retry"), style: .default, handler: { [weak self] _ in
            alert.dismiss(animated: true)
            self?.loadData()
        }))
        
        present(alert, animated: true)
    }
}

extension UserListingViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.users.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let user = viewModel.users[indexPath.row]
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "UserCell", for: indexPath) as? UserCell else {
            return UITableViewCell()
        }
        cell.configure(with: user, isFollowing: viewModel.isFollowing(user: user))
        cell.onFollowToggle = { [weak self] in
            self?.viewModel.toggleFollow(indexPath: indexPath)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        (cell as? UserCell)?.cancelImageLoading()
    }
}
