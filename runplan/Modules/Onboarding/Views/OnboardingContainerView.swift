//
//  OnboardingContainerView.swift
//  runplan
//
//  Created by Seree Saengchan on 3/5/2569 BE.
//

import SwiftUI

struct OnboardingContainerView: View {
    
    @ObservedObject var coordinator: OnboardingCoordinator
    
    @StateObject private var viewModel = OnboardingViewModel()
    
    var body: some View {
        ZStack {
            // Background
            Color(.systemBackground).ignoresSafeArea()
            
            switch coordinator.currentStep {
            case .goalSelection:
                GoalSelectionView(viewModel: viewModel)
            case .profileInput:
                ProfileInputView(viewModel: viewModel)
            case .previewPlan:
                // TODO: สร้างทีหลัง
                Text("Preview Plan")
            }
        }
        .onAppear {
            viewModel.coordinator = coordinator
            viewModel.input.onViewAppear()
        }
        .animation(.easeInOut(duration: 0.3), value: coordinator.currentStep)
    }
}
