//
//  Address.swift
//  Lesson 31. API
//
//  Created by Виктория Дисбаланс on 19.04.26.
//

import Foundation

struct Address: Codable {
    
    let street: String
    let suite: String
    let city: String
    let zipcode: String
    let geo: Geo
}
