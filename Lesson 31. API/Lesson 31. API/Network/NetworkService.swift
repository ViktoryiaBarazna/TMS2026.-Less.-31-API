//
//  NetworkService.swift
//  Lesson 31. API
//
//  Created by Виктория Дисбаланс on 19.04.26.
//

import Foundation

    // MARK: - Сетевой сервис

    final class NetworkService {
    
    // MARK: - Singleton
      static let shared = NetworkService()
    
    // MARK: - Properties
      private let baseURL = "https://jsonplaceholder.typicode.com"
      private let session: URLSession
    
    // MARK: Initialization
        private init() {
            let configuration = URLSessionConfiguration.default
            configuration.timeoutIntervalForRequest = 30
            configuration.timeoutIntervalForResource = 60
            configuration.waitsForConnectivity = true
            
            session = URLSession(configuration: configuration)
        }
        
    // MARK: - GCD подход (Completion Handler)
        
        func fetchUsers(completion: @escaping (Result<[User], NetworkError>) -> Void) {
            
            guard let url = URL(string: "\(baseURL)/users") else {
                completion(.failure(.invalidURL))
                return
            }
        
            
            let task = session.dataTask(with: url) { data, response, error in
                
                if let error {
                    completion(.failure(.networkError(error)))
                    return
                }
                
                guard let httpResponse = response as? HTTPURLResponse else {
                    completion(.failure(.noData))
                    return
                }
                
                guard (200...299).contains(httpResponse.statusCode) else {
                    completion(.failure(.httpError(statusCode: httpResponse.statusCode)))
                    return
                }
                
                guard let data else {
                    completion(.failure(.noData))
                    return
                }
                
                
                // Decode JSON
                do {
                    let decoder = JSONDecoder()
                    let users = try decoder.decode([User].self, from: data)
                    completion(.success(users))
                } catch {
                    completion(.failure(.decodingError(error)))
                }
            }
            
            task.resume()
        }
}

