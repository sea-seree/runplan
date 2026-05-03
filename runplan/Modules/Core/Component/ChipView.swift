//
//  ChipView.swift
//  runplan
//
//  Created by Seree Saengchan on 3/5/2569 BE.
//

import SwiftUI

struct ChipView: View {
    let title: String
    let isSelected: Bool
    let onTep: () -> Void
    
    var body: some View {
        Button(action: onTep) {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(isSelected ? .white : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.blue : Color(.systemGray6))
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 1.5)
                )
        }
    }
}
