//
//  SnackShoopingApp.swift
//  SnackShooping
//
//  Created by Arnaldo Baumanis on 8/26/25.
//

import SwiftUI
import SwiftData
import PassKit

@main
struct SnackShoopingApp: App {
    @AppStorage("isOnboarding") var isOnboarding: Bool = false
    
    var body: some Scene {
        WindowGroup {
            if isOnboarding {
                ProductListView()
                    .modelContainer(for: [Product.self])
            } else {
                OnboardingView()
            }
                
        }
    }
}
