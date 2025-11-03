//
//  GridSelectionView.swift
//  GazeTrackingDemo
//
//  グリッド選択画面: セルをタップして選択し、ボタンとして保存
//

import SwiftUI

struct GridSelectionView: View {
    @EnvironmentObject var appState: AppState
    @Binding var isPresented: Bool
    @State private var cellSize: CGFloat = 60

    // グリッドの列数と行数を計算
    private var columns: Int {
        let screenWidth = UIScreen.main.bounds.width
        return Int(screenWidth / cellSize)
    }

    private var rows: Int {
        let screenHeight = UIScreen.main.bounds.height
        return Int(screenHeight / cellSize)
    }

    private var totalCells: Int {
        columns * rows
    }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                // ヘッダー
                HStack {
                    Button(action: {
                        isPresented = false
                    }) {
                        Text("キャンセル")
                            .foregroundColor(.red)
                            .padding()
                    }

                    Spacer()

                    Text("セルを選択")
                        .font(.headline)

                    Spacer()

                    Button(action: {
                        appState.saveButtons()
                        isPresented = false
                    }) {
                        Text("保存")
                            .foregroundColor(.blue)
                            .padding()
                    }
                }
                .background(Color(UIColor.systemGray6))

                // グリッド
                ScrollView([.horizontal, .vertical]) {
                    VStack(spacing: 0) {
                        ForEach(0..<rows, id: \.self) { row in
                            HStack(spacing: 0) {
                                ForEach(0..<columns, id: \.self) { col in
                                    let cellNumber = row * columns + col + 1
                                    CellView(
                                        cellNumber: cellNumber,
                                        isSelected: appState.selectedCells.contains(cellNumber),
                                        size: cellSize
                                    )
                                    .onTapGesture {
                                        toggleCell(cellNumber)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private func toggleCell(_ cellNumber: Int) {
        if appState.selectedCells.contains(cellNumber) {
            appState.removeSelectedCell(cellNumber)
        } else {
            appState.addSelectedCell(cellNumber)
        }
    }
}

struct CellView: View {
    let cellNumber: Int
    let isSelected: Bool
    let size: CGFloat

    var body: some View {
        ZStack {
            Rectangle()
                .fill(isSelected ? Color.red.opacity(0.6) : Color.white)
                .frame(width: size, height: size)
                .border(Color.gray, width: 1)

            Text("\(cellNumber)")
                .font(.system(size: 12))
                .foregroundColor(isSelected ? .white : .black)
        }
    }
}

#Preview {
    GridSelectionView(isPresented: .constant(true))
        .environmentObject(AppState())
}
