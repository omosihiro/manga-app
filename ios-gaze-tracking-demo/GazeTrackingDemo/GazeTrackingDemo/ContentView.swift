//
//  ContentView.swift
//  GazeTrackingDemo
//
//  メイン画面: 新規ボタンと実行ボタンを持つ白画面
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingGridSelection = false
    @State private var showingExecution = false

    var body: some View {
        NavigationView {
            ZStack {
                Color.white
                    .ignoresSafeArea()

                VStack {
                    HStack {
                        // 新規ボタン（左上）
                        Button(action: {
                            appState.clearSelection()
                            showingGridSelection = true
                        }) {
                            Text("新規")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.white)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 12)
                                .background(Color.blue)
                                .cornerRadius(8)
                        }
                        .padding(.leading, 20)

                        Spacer()

                        // 実行ボタン（右上）
                        if !appState.buttons.isEmpty {
                            Button(action: {
                                showingExecution = true
                            }) {
                                Text("実行")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 12)
                                    .background(Color.green)
                                    .cornerRadius(8)
                            }
                            .padding(.trailing, 20)
                        }
                    }
                    .padding(.top, 20)

                    Spacer()
                }
            }
            .navigationBarHidden(true)
            .fullScreenCover(isPresented: $showingGridSelection) {
                GridSelectionView(isPresented: $showingGridSelection)
                    .environmentObject(appState)
            }
            .fullScreenCover(isPresented: $showingExecution) {
                ExecutionView(isPresented: $showingExecution)
                    .environmentObject(appState)
            }
        }
        .onAppear {
            appState.loadButtons()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
