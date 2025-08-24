//
//  ItemGridCell.swift
//  SharedUI
//
//  Created by zeekands on 04/07/25.
//


import SwiftUI

// ItemGridCell yang lebih generik untuk Film dan TV Show
public struct ItemGridCell<Item: Identifiable & Hashable, Content: View>: View {
    public let item: Item
    @ViewBuilder public let content: (Item) -> Content // Closure untuk konten custom

    public init(item: Item, @ViewBuilder content: @escaping (Item) -> Content) {
        self.item = item
        self.content = content
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            content(item)
                .cornerRadius(12)
                .shadow(radius: 5)
        }
        .padding(.bottom, 8)
    }
}
