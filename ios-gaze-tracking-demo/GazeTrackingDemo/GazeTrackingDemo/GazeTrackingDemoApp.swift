//
//  GazeTrackingDemoApp.swift
//  GazeTrackingDemo
//
//  アプリケーションのエントリーポイント
//

import SwiftUI

@main
struct GazeTrackingDemoApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
