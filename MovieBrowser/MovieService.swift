//
//  MovieService.swift
//  MovieBrowser
//
//  Created by Xiaohe Hu on 5/23/26.
//

import Foundation

struct MovieResponse: Codable {
    let results: [Movie]
}

struct MovieService {
    private let apiKey = "DEMO_KEY"
    private let baseURL = "https://api.themoviedb.org/3/trending/movie/day"

    func fetch() async throws -> [Movie] {
        guard let url = URL(string: "\(baseURL)?api_key=\(apiKey)&page=1") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(MovieResponse.self, from: data)
        return decoded.results
    }
}
