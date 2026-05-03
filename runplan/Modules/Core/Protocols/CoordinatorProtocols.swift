//
//  CoordinatorProtocols.swift
//  runplan
//
//  Created by Seree Saengchan on 2/5/2569 BE.
//

protocol OnboardingCoordinatorDelegate: AnyObject {
    func onboardingDidComplete()
}

protocol TrainingCoordinatorDelegate: AnyObject {
    func traningRequestedNotificationSetup()
    func traningRequestedSettings()
}
