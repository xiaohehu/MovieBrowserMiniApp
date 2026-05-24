//
//   MovieDetailView.swift
//  MovieBrowser
//
//  Created by Xiaohe Hu on 5/23/26.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: movie.posterURL) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().scaledToFit()
                    case .failure:
                        Color.gray.opacity(0.3)
                            .frame(height: 300)
                    default:
                        ProgressView()
                            .frame(height: 300)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(movie.title)
                        .font(.title2)
                        .bold()
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        Text(String(format: "%.1f", movie.voteAverage))
                        Text("· \(movie.releaseYear)")
                            .foregroundStyle(.secondary)
                    }
                    Text(movie.overview)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
