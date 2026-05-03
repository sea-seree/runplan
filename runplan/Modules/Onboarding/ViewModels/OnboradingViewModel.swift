//
//  OnboradingViewModel.swift
//  runplan
//
//  Created by Seree Saengchan on 3/5/2569 BE.
//

import Foundation
internal import Combine

enum RunDistance: String, CaseIterable {
    case fiveKm = "5K"
    case tenKm = "10K"
    case halfMarathon = "21K"
}

enum RunExperience: String, CaseIterable {
    case beginner = "เพิ่งเริ่มต้น"
    case intermediate = "น้อยกว่า 1 ปี"
    case advanced = "1 ปีขึ้นไป"
}

enum Gender: String, CaseIterable {
    case male = "ชาย"
    case female = "หญิง"
}

class OnboardingViewModel: ObservableObject {
    struct Input {
        var onViewAppear: () -> Void
        var didSelectDistance: (RunDistance) -> Void
        var didSelectTargetTime: (String) -> Void
        var didSelectExperience: (RunExperience) -> Void
        var didSelectGender: (Gender) -> Void
        var didChangeAge: (String) -> Void
        var didChangeVO2Max: (String) -> Void
        var didTapNext: () -> Void
        var didTapConfirm: () -> Void
        var goBack: () -> Void
    }
    
    struct Output {
        var isLoading: Bool = false
        var errorMessage: String? = nil
        var targetTimes: [String] = []          // เปลี่ยนไปตาม Distance ที่เลือก
        var isNextEnabled: Bool = false         // ปุ่ม Next กดไป
        var isConfirmEnabled: Bool = false      // ปุ่ม Confirm กดได้่ไหม
    }
    
    @Published var output: Output = .init()
    
    private(set) var selectedDistance: RunDistance? = nil
    private(set) var selectedTargetTime: String? = nil
    private(set) var selectedExperience: RunExperience? = nil
    private(set) var selectedGender: Gender? = nil
    private(set) var age: String = ""
    private(set) var vO2Max: String = ""
    
    weak var coordinator: OnboardingCoordinator?
    
    private var cancellables = Set<AnyCancellable>()
    
    lazy var input: Input = .init(
        onViewAppear: { [weak self] in
            self?.onViewAppear()
        },
        didSelectDistance: { [weak self] distance in
            self?.selectDistance(distance)
        },
        didSelectTargetTime: { [weak self] time in
            self?.selectedTargetTime = time
            self?.validateStetp1()
        },
        didSelectExperience: { [weak self] exp in
            self?.selectedExperience = exp
            self?.validateStetp2()
        },
        didSelectGender: { [weak self] gender in
            self?.selectedGender = gender
            self?.validateStetp2()
        },
        didChangeAge: { [weak self] age in
            self?.age = age
            self?.validateStetp2()
        },
        didChangeVO2Max: { [weak self] vo2Max in
            self?.vO2Max = vo2Max
        },
        didTapNext: { [weak self] in
            self?.coordinator?.gotoProfileInput()
        },
        didTapConfirm: { [weak self] in
            self?.coordinator?.gotoGoalSelection()
        },
        goBack: { [weak self] in
            self?.coordinator?.gotoGoalSelection()
        }
    )
    
    private func onViewAppear() {
        // TODO: โหลด MOCK Data
    }
    
    private func selectDistance(_ distance: RunDistance) {
        selectedDistance = distance
        selectedTargetTime = nil                        // Reset เวลาเมื่อเปลี่ยนระยะ
        output.targetTimes = targetTimes(for: distance) // อัปเดต Choices
        validateStetp1()
    }
    
    private func targetTimes(for distance: RunDistance) -> [String] {
        switch distance {
        case .fiveKm:           return ["30 นาที", "25 นาที"]
        case .tenKm:            return ["60 นาที", "55 นาที", "50 นาที", "45 นาที"]
        case .halfMarathon:     return ["2:10 ชม.", "2:00 ชม.", "1:55 ชม.", "1:50 ชม."]
        }
    }
    
    // Validate Step 1 — เปิดปุ่ม Next ได้เมื่อเลือกครบ
    private func validateStetp1() {
        output.isNextEnabled = selectedDistance != nil && selectedTargetTime != nil
    }
    
    // Validate Step 2 — เปิดปุ่ม Confirm ได้เมื่อกรอกครบ
    private func validateStetp2() {
        let ageValid = !age.isEmpty && Int(age) != nil
        output.isConfirmEnabled = selectedGender != nil
            && selectedExperience != nil
            && ageValid
    }
}
