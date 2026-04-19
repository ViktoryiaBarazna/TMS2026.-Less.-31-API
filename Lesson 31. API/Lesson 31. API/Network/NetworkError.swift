//
//  NetworkError.swift
//  Lesson 31. API
//
//  Created by Виктория Дисбаланс on 19.04.26.
//

import Foundation


// MARK: - Ошибки сети

enum NetworkError: Error, LocalizedError {
    case invalidURL               // Неверный URL (например, опечатка в адресе)
    case noData                   // Сервер вернул пустой ответ
    case httpError(statusCode: Int) // HTTP ошибка (404, 500 и т.д.)
    case decodingError(Error)     // Не удалось распарсить JSON
    case networkError(Error)      // Проблема с интернетом

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Неверный URL"
        case .noData:
            return "Нет данных в ответе"
        case .httpError(let statusCode):
            return "HTTP ошибка: \(statusCode)"
        case .decodingError(let error):
            return "Ошибка декодирования: \(error.localizedDescription)"
        case .networkError(let error):
            return "Ошибка сети: \(error.localizedDescription)"
        }
    }
}
