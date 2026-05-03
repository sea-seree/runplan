//
//  GoalSelectionView.swift
//  runplan
//
//  Created by Seree Saengchan on 3/5/2569 BE.
//

// OnboardingKit/Views/GoalSelectionView.swift
import SwiftUI

struct GoalSelectionView: View {

    @ObservedObject var viewModel: OnboardingViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // MARK: Header
            headerView

            ScrollView {
                VStack(alignment: .leading, spacing: 32) {

                    // MARK: เลือกระยะ
                    sectionView(title: "เลือกระยะที่ต้องการวิ่ง") {
                        FlowLayoutView(items: RunDistance.allCases.map { $0.rawValue }) { item in
                            ChipView(
                                title: item,
                                isSelected: viewModel.selectedDistance?.rawValue == item
                            ) {
                                if let distance = RunDistance(rawValue: item) {
                                    viewModel.input.didSelectDistance(distance)
                                }
                            }
                        }
                    }

                    // MARK: เลือกเวลาเป้าหมาย (แสดงเมื่อเลือกระยะแล้ว)
                    if !viewModel.output.targetTimes.isEmpty {
                        sectionView(title: "เวลาเป้าหมาย") {
                            FlowLayoutView(items: viewModel.output.targetTimes) { item in
                                ChipView(
                                    title: item,
                                    isSelected: viewModel.selectedTargetTime == item
                                ) {
                                    viewModel.input.didSelectTargetTime(item)
                                }
                            }
                        }
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .animation(.easeInOut(duration: 0.25), value: viewModel.output.targetTimes.isEmpty)
            }

            Spacer()

            // MARK: ปุ่ม Next
            primaryButton(
                title: "ถัดไป",
                isEnabled: viewModel.output.isNextEnabled
            ) {
                viewModel.input.didTapNext()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
        }
    }

    // MARK: - Header
    private var headerView: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("ขั้นที่ 1 จาก 2")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Text("เป้าหมายของคุณ")
                .font(.title2.bold())
                .foregroundColor(.primary)
        }
        .padding(.horizontal, 20)
        .padding(.top, 24)
        .padding(.bottom, 8)
    }

    // MARK: - Section Helper
    private func sectionView<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            content()
        }
    }

    // MARK: - Primary Button Helper
    private func primaryButton(
        title: String,
        isEnabled: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(isEnabled ? Color.blue : Color.gray.opacity(0.4))
                .cornerRadius(12)
        }
        .disabled(!isEnabled)
    }
}
