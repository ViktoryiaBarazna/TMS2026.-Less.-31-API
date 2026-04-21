//
//  ViewController.swift
//  Lesson 31. API
//
//  Created by Виктория Дисбаланс on 19.04.26.
//

import UIKit

final class ViewController: UIViewController, UITableViewDelegate {

    // MARK: - Subviews
    private let updateListButton = UIButton(type: .system)
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private let tableView = UITableView()
    private let errorLabel = UILabel()
    
    // MARK: Data
    private var users: [User] = []
    private let networkService = NetworkService.shared
    
    // MARK: - Lifecycles
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubViews()
        setupConstraints()
        
        // Автоматическая загрузка данных при запуске
        fetchUsers()
    }
    
    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .black
        title = "Спiсак iнагентау"
        
        let appearance = UINavigationBarAppearance()
           appearance.configureWithOpaqueBackground()
           appearance.backgroundColor = .black
           appearance.titleTextAttributes = [
               .foregroundColor: UIColor.green,
               .font: UIFont.boldSystemFont(ofSize: 30)
           ]
           
           navigationController?.navigationBar.standardAppearance = appearance
           navigationController?.navigationBar.scrollEdgeAppearance = appearance
           navigationController?.navigationBar.tintColor = .white
       }
    
    private func setupSubViews() {
        updateListButton.setTitle("Абнавiць", for: .normal)
        updateListButton.setTitleColor(.green, for: .normal)
        updateListButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        updateListButton.layer.cornerRadius = 14
        updateListButton.layer.borderWidth = 1
        updateListButton.layer.borderColor = UIColor.green.cgColor
        updateListButton.addTarget(self, action: #selector(fetchUsers), for: .touchUpInside)
        
        activityIndicator.hidesWhenStopped = true
        activityIndicator.color = .red
        
        tableView.register(UserCell.self, forCellReuseIdentifier: "UserCell")
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 60
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.backgroundColor = .black
        
        errorLabel.font = .systemFont(ofSize: 18, weight: .medium)
        errorLabel.textColor = .systemRed
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0
        errorLabel.isHidden = true
        
        [updateListButton, activityIndicator, tableView, errorLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            updateListButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            updateListButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            updateListButton.widthAnchor.constraint(equalToConstant: 150),
            updateListButton.heightAnchor.constraint(equalToConstant: 50),
            
            activityIndicator.topAnchor.constraint(equalTo: updateListButton.bottomAnchor, constant: 30),
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            errorLabel.topAnchor.constraint(equalTo: activityIndicator.bottomAnchor, constant: 40),
            errorLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            errorLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            tableView.topAnchor.constraint(equalTo: errorLabel.bottomAnchor, constant: 10),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    // MARK: - Actions
    @objc private func fetchUsers() {
        users = []
        errorLabel.isHidden = true
        tableView.reloadData()
        
        updateListButton.isEnabled = false
        activityIndicator.startAnimating()
        
        networkService.fetchUsers { [weak self] result in
            DispatchQueue.main.async {
                self?.activityIndicator.stopAnimating()
                self?.updateListButton.isEnabled = true
                
                switch result {
                case .success(let fetchedUsers):
                    self?.users = fetchedUsers
                    self?.tableView.reloadData()
                    
                case .failure(let error):
                    self?.errorLabel.text = "❌ \(error.localizedDescription)"
                    self?.errorLabel.isHidden = false
                }
            }
        }
    }
}

// MARK: - UITableViewDataSource
extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "UserCell", for: indexPath) as? UserCell else {
            return UITableViewCell()
        }
        
        let user = users[indexPath.row]
        cell.configure(with: user)
        return cell
    }
}

// MARK: - UITableViewDelegate (переход на отдельный экран)
extension ViewController {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let selectedUser = users[indexPath.row]
        let detailVC = InagentDetailViewController(user: selectedUser)
        navigationController?.pushViewController(detailVC, animated: true)
    }
}

