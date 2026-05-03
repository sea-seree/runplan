//
//  FlowLayoutView.swift
//  runplan
//
//  Created by Seree Saengchan on 3/5/2569 BE.
//

// CoreKit/Components/FlowLayoutView.swift
import SwiftUI

struct FlowLayoutView: View {
    let items: [String]
    let itemView: (String) -> AnyView

    @State private var itemWidths: [String: CGFloat] = [:]
    @State private var containerWidth: CGFloat = 0

    private let hSpacing: CGFloat = 8
    private let vSpacing: CGFloat = 8
    private let rowHeight: CGFloat = 36

    init(items: [String], @ViewBuilder itemView: @escaping (String) -> some View) {
        self.items = items
        self.itemView = { AnyView(itemView($0)) }
    }

    var body: some View {
        // Step 1: วัดความกว้างของ Container ก่อน
        GeometryReader { geometry in
            Color.clear
                .onAppear { containerWidth = geometry.size.width }
                .onChange(of: geometry.size.width) { containerWidth = $0 }
        }
        .frame(height: 0) // ไม่กินพื้นที่

        // Step 2: วัดขนาดของแต่ละ Chip จริงๆ (ซ่อนไว้)
        ZStack {
            ForEach(items, id: \.self) { item in
                itemView(item)
                    .fixedSize()
                    .background(
                        GeometryReader { geo in
                            Color.clear.onAppear {
                                itemWidths[item] = geo.size.width
                            }
                        }
                    )
                    .opacity(0) // ซ่อนไว้ แค่วัดขนาด
            }
        }
        .frame(height: 0) // ไม่กินพื้นที่

        // Step 3: Layout จริงๆ โดยใช้ width ที่วัดได้
        ZStack(alignment: .topLeading) {
            ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                let position = calculatePosition(for: index)
                itemView(item)
                    .fixedSize()
                    .offset(x: position.x, y: position.y)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: calculateTotalHeight())
    }

    // คำนวณตำแหน่ง X, Y ของแต่ละ item
    private func calculatePosition(for targetIndex: Int) -> CGPoint {
        var x: CGFloat = 0
        var y: CGFloat = 0

        for index in 0..<targetIndex {
            let item = items[index]
            let width = itemWidths[item] ?? 60

            if x + width + hSpacing + (itemWidths[items[targetIndex]] ?? 60) > containerWidth {
                x = 0
                y += rowHeight + vSpacing
            } else {
                x += width + hSpacing
            }
        }

        // เช็คว่า item ปัจจุบันต้องขึ้นบรรทัดใหม่ไหม
        if targetIndex > 0 {
            let prevItem = items[targetIndex - 1]
            let prevWidth = itemWidths[prevItem] ?? 60
            let currentWidth = itemWidths[items[targetIndex]] ?? 60
            var checkX: CGFloat = 0
            var checkY: CGFloat = 0

            for index in 0..<targetIndex {
                let item = items[index]
                let width = itemWidths[item] ?? 60
                if checkX + width + hSpacing > containerWidth {
                    checkX = 0
                    checkY += rowHeight + vSpacing
                }
                checkX += width + hSpacing
            }

            x = checkX
            y = checkY

            if x + currentWidth > containerWidth {
                x = 0
                y += rowHeight + vSpacing
            }
        }

        return CGPoint(x: x, y: y)
    }

    // คำนวณความสูงทั้งหมด
    private func calculateTotalHeight() -> CGFloat {
        guard containerWidth > 0, !itemWidths.isEmpty else {
            return rowHeight
        }

        var x: CGFloat = 0
        var y: CGFloat = 0

        for item in items {
            let width = itemWidths[item] ?? 60
            if x + width > containerWidth && x > 0 {
                x = 0
                y += rowHeight + vSpacing
            }
            x += width + hSpacing
        }

        return y + rowHeight
    }
}
