//
//  ContentView.swift
//  MovieBrowser
//
//  Created by Xiaohe Hu on 5/23/26.
//

import SwiftUI

struct ContentView: View {
    @State private var vm = MovieViewModel()

    var body: some View {
        NavigationStack {
            Group {
                switch vm.state {
                case .loading:
                    ProgressView("Loading...")

                case .loaded(let movies):
                    List(movies) { movie in
                        NavigationLink(destination: MovieDetailView(movie: movie)) {
                            MovieCell(movie: movie)
                        }
                    }
                    .refreshable {
                        await vm.loadMovies()
                    }

                case .error(let message):
                    VStack(spacing: 16) {
                        Text(message)
                            .foregroundStyle(.secondary)
                        Button("Retry") {
                            Task { await vm.loadMovies() }
                        }
                    }
                }
            }
            .navigationTitle("Trending Movies")
        }
        .task {
            await vm.loadMovies()
        }
    }
}

