//
//  MovieViewModel.swift
//  MovieBrowser
//
//  Created by Xiaohe Hu on 5/23/26.
//

import Foundation

@Observable
class MovieViewModel {
    enum ViewState {
        case loading
        case loaded([Movie])
        case error(String)
    }

    var state: ViewState = .loading

    private let service = MovieService()
    

    func loadMovies() async {
        state = .loading
        do {
            let movies = try await service.fetch()
            state = .loaded(movies)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
