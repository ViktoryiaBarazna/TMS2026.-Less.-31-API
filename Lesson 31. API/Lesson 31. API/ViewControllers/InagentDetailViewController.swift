//
//  InagentDetailViewController.swift
//  Lesson 31. API
//
//  Created by Виктория Дисбаланс on 19.04.26.
//

import UIKit

final class InagentDetailViewController: UIViewController {
    
    // MARK: - Subviews
    private let user: User
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let stackView = UIStackView()
    
    // MARK: Initialization
    init(user: User) {
        self.user = user
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycles
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubViews()
        setupConstraints()
        fillData()
    }
    
    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .black
        title = "Паднаготная"
    }

    private func setupSubViews() {
        
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .fill
        stackView.distribution = .fill
        
        [scrollView, contentView, stackView].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(stackView)
    }
    
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    
       private func fillData() {
        let fields: [(title: String, value: String)] = [
            ("Нумар", "\(user.id)"),
            ("Iмя, iмя па бацьку", user.name),
            ("Клiчка", user.username),
            ("Почта", user.email),
            ("Адрэс", """
                \(user.address.street)
                \(user.address.suite)
                \(user.address.city)
                \(user.address.zipcode)
                (\(user.address.geo.lat), \(user.address.geo.lng))
                """),
            ("Тэлефон", user.phone),
            ("Сайт", user.website),
            ("На каво работае", """
                \(user.company.name)
                \(user.company.catchPhrase)
                \(user.company.bs)
                """)
        ]
        
        for field in fields {
            let label = UILabel()
            label.numberOfLines = 0
            let attributedText = NSMutableAttributedString(
                string: "\(field.title): ",
                attributes: [
                    .font: UIFont.boldSystemFont(ofSize: 17),
                    .foregroundColor: UIColor.green
                ]
            )
            attributedText.append(NSAttributedString(
                string: field.value,
                attributes: [
                    .font: UIFont.boldSystemFont(ofSize: 17),
                    .foregroundColor: UIColor.red
                ]
            ))
            label.attributedText = attributedText
            stackView.addArrangedSubview(label)
        }
    }
}
