//
//  ProfileInputView.swift
//  runplan
//
//  Created by Seree Saengchan on 3/5/2569 BE.
//

import SwiftUI

struct ProfileInputView: View {
    @ObservedObject var viewModel: OnboardingViewModel
    
    @FocusState private var focusedField: Field?
    
    private enum Field {
        case age, vo2Max
    }
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            headerView
            
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    
                    // MARK: เพศ
                    sectionView(title: "เพศ") {
                        HStack(spacing: 12) {
                            ForEach(Gender.allCases, id: \.self) { gender in
                                ChipView(
                                    title: gender.rawValue,
                                    isSelected: viewModel.selectedGender == gender
                                ) {
                                    viewModel.input.didSelectGender(gender)
                                }
                            }
                        }
                    }
                    
                    sectionView(title: "อายุ") {
                        HStack {
                            TextField("เช่น 28", text: Binding(
                                get: { viewModel.age },
                                set: { viewModel.input.didChangeAge($0) }
                            ))
                            .keyboardType(.numberPad)
                            .focused($focusedField, equals: .age)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                            
                            Text("ปี")
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    sectionView(title: "ประสบการณ์วิ่ง") {
                        VStack(spacing: 8) {
                            ForEach(RunExperience.allCases, id: \.self) { exp in
                                experienceRow(exp)
                            }
                        }
                    }
                    
                    // MARK: VO2Max (Optional)
                    sectionView(title: "VO2Max (ไม่บังคับ)") {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                TextField("เช่น 42", text: Binding(
                                    get: { viewModel.vO2Max },
                                    set: { viewModel.input.didChangeVO2Max($0) }
                                ))
                                .keyboardType(.decimalPad)
                                .focused($focusedField, equals: .vo2Max)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(Color(.systemGray6))
                                .cornerRadius(10)

                                Text("ml/kg/min")
                                    .foregroundColor(.secondary)
                                    .fixedSize()
                            }

                            // hint text
                            Text("เช็คได้จาก Apple Watch หรือ Garmin")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 32)
            }
            .onTapGesture {
                focusedField = nil
            }
            
            Spacer()
            
            bottomButtons
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("เสร็จ") { focusedField = nil }
            }
        }
    }
    
    // MARK: - Header
    private var headerView: some View {
        HStack {
            // ปุ่มย้อนกลับ
            Button {
                viewModel.input.goBack()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.headline)
                    .foregroundColor(.primary)
            }

            Spacer()
        }
        .overlay {
            VStack(spacing: 4) {
                Text("ขั้นที่ 2 จาก 2")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("ข้อมูลของคุณ")
                    .font(.title2.bold())
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 24)
        .padding(.bottom, 8)
    }
    
    // MARK: - Experience Row
    private func experienceRow(_ exp: RunExperience) -> some View {
        let isSelected = viewModel.selectedExperience == exp

        return Button {
            viewModel.input.didSelectExperience(exp)
        } label: {
            HStack {
                Text(exp.rawValue)
                    .font(.subheadline)
                    .foregroundColor(.primary)

                Spacer()

                // Checkmark
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(isSelected ? .blue : .secondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(isSelected ? Color.blue.opacity(0.08) : Color(.systemGray6))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 1.5)
            )
        }
    }
    
    // MARK: - Bottom Buttons
    private var bottomButtons: some View {
        VStack(spacing: 12) {
            // ปุ่มหลัก Confirm
            Button {
                viewModel.input.didTapConfirm()
            } label: {
                Text("สร้างแผนของฉัน")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        viewModel.output.isConfirmEnabled
                            ? Color.blue
                            : Color.gray.opacity(0.4)
                    )
                    .cornerRadius(12)
            }
            .disabled(!viewModel.output.isConfirmEnabled)
        }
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
}
