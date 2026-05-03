//
//  OnboardingCoordinator.swift
//  runplan
//
//  Created by Seree Saengchan on 3/5/2569 BE.
//

import SwiftUI
internal import Combine

enum OnboardingStep {
    case goalSelection
    case profileInput
    case previewPlan
}

class OnboardingCoordinator: ObservableObject {
    
    // MARK: - Published ให้ View รู้ว่าอยู่ Step ไหน
    @Published var currentStep: OnboardingStep = .goalSelection
    
    // MARK: - Delegate คุยออกไปหา AppCoordinator
    weak var delegate: OnboardingCoordinatorDelegate?
    
    // MARK: - Navigate ไป Step ถัดไป (คุยในกล่อง)
    func gotoProfileInput() {
        currentStep = .profileInput
    }
    
    func gotoGoalSelection() {
        currentStep = .goalSelection
    }
    
    func onboardingComplete() {
        delegate?.onboardingDidComplete()
    }
    
    
}
