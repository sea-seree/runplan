//
//  AppCoordinator.swift
//  runplan
//
//  Created by Seree Saengchan on 2/5/2569 BE.
//

import SwiftUI
internal import Combine


// MARK: - State ที่บอกว่าตอนนี้ App อยู่หน้าไหน
enum AppRoute {
    case onboarding   // ยังไม่มี Plan
    case main         // มี Plan แล้ว
}

// MARK: - AppCoordinator
class AppCoordinator: ObservableObject {
    
    @Published var currentRoute: AppRoute = .onboarding
    
    let onboardingCoordinator = OnboardingCoordinator()
    
    init() {
        // TODO: เช็คว่ามี Plan เก็บอยู่ใน SwiftData ไหม
        // ถ้ามี → .main, ถ้าไม่มี → .onboarding
        currentRoute = .onboarding
    }
    
    func onboardingDidComplete() {
        currentRoute = .main
    }
    
    func trainingRequestedNotificationSetup() {
        // TODO: เปิด NotificationKit
        print("AppCoordinator: เปิด NotificationKit")
    }

    func trainingRequestedSettings() {
        // TODO: เปิด SettingsKit
        print("AppCoordinator: เปิด SettingsKit")
    }
}

struct AppCoordinatorView: View {
    @ObservedObject var coordinator: AppCoordinator
    
    var body: some View {
        switch coordinator.currentRoute {
        case .onboarding:
            OnboardingContainerView(coordinator: coordinator.onboardingCoordinator)
        case.main:
            Text("Main Screen")  // TODO: เปลี่ยนเป็น TrainingKit
        }
    }
}


extension AppCoordinator: OnboardingCoordinatorDelegate {}
extension AppCoordinator: TrainingCoordinatorDelegate {
    func traningRequestedNotificationSetup() {
        // TODO: -
    }
    
    func traningRequestedSettings() {
        // TODO: -
    }
}
