//
//  PosterImageView.swift
//  SharedUI
//
//  Created by zeekands on 04/07/25.
//


import SwiftUI

// Ini adalah helper View untuk memuat gambar dari URL
// Untuk proyek profesional, pertimbangkan library seperti Kingfisher atau Nuke.
// Untuk saat ini, kita gunakan AsyncImage bawaan SwiftUI.
public struct PosterImageView: View {
    public let imagePath: String? // Path relatif dari TMDB (misal: "/path/to/image.jpg")
    public let imageType: ImageType // Poster atau Backdrop
    
    public enum ImageType {
        case poster
        case backdrop
        
        public var baseURL: String {
            switch self {
            case .poster: return "https://image.tmdb.org/t/p/w500" // Ukuran w500 untuk poster
            case .backdrop: return "https://image.tmdb.org/t/p/w1280" // Ukuran w1280 untuk backdrop
            }
        }
        
        public var placeholderName: String {
            switch self {
            case .poster: return "placeholder_poster"
            case .backdrop: return "placeholder_backdrop"
            }
        }
    }

    public init(imagePath: String?, imageType: ImageType) {
        self.imagePath = imagePath
        self.imageType = imageType
    }
    
    public var body: some View {
        if let path = imagePath, let url = URL(string: imageType.baseURL + path) {
            AsyncImage(url: url) { phase in
                switch phase {
                case .empty:
                    LoadingIndicator()
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Image(imageType.placeholderName) // Gunakan placeholder dari Assets.xcassets
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.gray)
                @unknown default:
                    EmptyView()
                }
            }
        } else {
            Image(imageType.placeholderName)
                .resizable()
                .scaledToFit()
                .foregroundColor(.gray)
        }
    }
}