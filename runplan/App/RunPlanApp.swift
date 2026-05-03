//
//  runplanApp.swift
//  runplan
//
//  Created by Seree Saengchan on 2/5/2569 BE.
//

import SwiftUI
import SwiftData

@main
struct RunPlanApp: App {
    @StateObject private var appCoordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            AppCoordinatorView(coordinator: appCoordinator)
        }
    }
}
