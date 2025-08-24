//
//  ErrorView.swift
//  SharedUI
//
//  Created by zeekands on 04/07/25.
//


import SwiftUI

public struct ErrorView: View {
    public let message: String
    public let retryAction: (() -> Void)? // Optional action to retry

    public init(message: String, retryAction: (() -> Void)? = nil) {
        self.message = message
        self.retryAction = retryAction
    }
    
    public var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.largeTitle)
                .foregroundColor(.red)
            Text("Oops, Something Went Wrong!")
                .font(.headline)
                .foregroundColor(.textPrimary)
            Text(message)
                .font(.subheadline)
                .foregroundColor(.textSecondary)
                .multilineTextAlignment(.center)
            
            if let retryAction = retryAction {
                Button("Try Again") {
                    retryAction()
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.appPrimary)
            }
        }
        .padding()
        .background(Color.backgroundPrimary)
        .cornerRadius(10)
        .shadow(radius: 5)
    }
}