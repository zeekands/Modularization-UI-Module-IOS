//
//  LoadingIndicator.swift
//  SharedUI
//
//  Created by zeekands on 04/07/25.
//


import SwiftUI

public struct LoadingIndicator: View {
    public init() {}
    
    public var body: some View {
        ProgressView()
            .progressViewStyle(.circular)
            .scaleEffect(1.5)
            .padding()
            .tint(Color.appAccent) // Menggunakan warna kustom
    }
}