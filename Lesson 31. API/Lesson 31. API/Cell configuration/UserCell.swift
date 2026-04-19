//
//  UserCell.swift
//  Lesson 31. API
//
//  Created by Виктория Дисбаланс on 19.04.26.
//

import UIKit

final class UserCell: UITableViewCell {
    
    // MARK: - Subviews
    private let avatarImageView = UIImageView()
    private let nameLabel = UILabel()
    private let containerView = UIView()
    private let horizontalStackView = UIStackView()
    
    // MARK: Initialization
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Layout
    private func setupSubviews() {
        backgroundColor = .clear
        selectionStyle = .none
        
        let chevronImageView = UIImageView(image: UIImage(systemName: "chevron.right"))
            chevronImageView.tintColor = .white
            chevronImageView.sizeToFit()
            accessoryView = chevronImageView
        
        containerView.backgroundColor = .black
        containerView.layer.cornerRadius = 10
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = UIColor.red.cgColor
        
        avatarImageView.contentMode = .scaleAspectFill
        avatarImageView.clipsToBounds = true
        avatarImageView.layer.cornerRadius = 10
        avatarImageView.image = UIImage(systemName: "person.circle.fill")
        avatarImageView.tintColor = .red
        avatarImageView.backgroundColor = .black
        
        nameLabel.font = .systemFont(ofSize: 18, weight: .medium)
        nameLabel.numberOfLines = 0
        nameLabel.textColor = .white
        
        horizontalStackView.axis = .horizontal
        horizontalStackView.spacing = 12
        horizontalStackView.alignment = .center
        horizontalStackView.distribution = .fill
        
        [avatarImageView, nameLabel].forEach { horizontalStackView.addArrangedSubview($0) }
        
        containerView.addSubview(horizontalStackView)
        contentView.addSubview(containerView)
        
        [containerView, horizontalStackView, avatarImageView, nameLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            horizontalStackView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            horizontalStackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            horizontalStackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            horizontalStackView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -12),
            
            avatarImageView.widthAnchor.constraint(equalToConstant: 50),
            avatarImageView.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func configure(with user: User) {
        nameLabel.text = user.name
    }
}

