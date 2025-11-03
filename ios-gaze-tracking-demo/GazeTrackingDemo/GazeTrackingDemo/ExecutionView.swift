//
//  ExecutionView.swift
//  GazeTrackingDemo
//
//  実行画面: 視線トラッキングでボタンの色を変更
//

import SwiftUI

struct ExecutionView: View {
    @EnvironmentObject var appState: AppState
    @Binding var isPresented: Bool
    @State private var hoveredButtonId: UUID? = nil
    @State private var cellSize: CGFloat = 60

    // グリッドの列数を計算
    private var columns: Int {
        let screenWidth = UIScreen.main.bounds.width
        return Int(screenWidth / cellSize)
    }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                // ヘッダー
                HStack {
                    Spacer()

                    Text("視線トラッキング実行中")
                        .font(.headline)

                    Spacer()

                    Button(action: {
                        isPresented = false
                    }) {
                        Text("終了")
                            .foregroundColor(.red)
                            .padding()
                    }
                }
                .background(Color(UIColor.systemGray6))

                // ボタン表示エリア
                GeometryReader { geometry in
                    ZStack {
                        // グリッドの背景セル（薄く表示）
                        let rows = Int(geometry.size.height / cellSize)
                        VStack(spacing: 0) {
                            ForEach(0..<rows, id: \.self) { row in
                                HStack(spacing: 0) {
                                    ForEach(0..<columns, id: \.self) { col in
                                        Rectangle()
                                            .fill(Color.clear)
                                            .frame(width: cellSize, height: cellSize)
                                            .border(Color.gray.opacity(0.2), width: 0.5)
                                    }
                                }
                            }
                        }

                        // 作成されたボタンを配置
                        ForEach(appState.buttons) { button in
                            let position = calculatePosition(for: button.cellNumber, in: geometry.size)

                            GazeTrackingButton(
                                label: "ボタン\(button.orderNumber)",
                                isHovered: hoveredButtonId == button.id,
                                size: cellSize
                            )
                            .position(position)
                            .accessibilityLabel("ボタン\(button.orderNumber)")
                            .accessibilityHint("視線を合わせると色が変わります")
                            .accessibilityAddTraits(.isButton)
                            .onTapGesture {
                                // タップでホバー状態をシミュレート
                                if hoveredButtonId == button.id {
                                    hoveredButtonId = nil
                                } else {
                                    hoveredButtonId = button.id
                                }
                            }
                        }
                    }
                }
            }
        }
        .onAppear {
            // アクセシビリティ機能を有効化
            setupAccessibility()
        }
    }

    // セル番号から画面上の位置を計算
    private func calculatePosition(for cellNumber: Int, in size: CGSize) -> CGPoint {
        let row = (cellNumber - 1) / columns
        let col = (cellNumber - 1) % columns

        let x = CGFloat(col) * cellSize + cellSize / 2
        let y = CGFloat(row) * cellSize + cellSize / 2

        return CGPoint(x: x, y: y)
    }

    private func setupAccessibility() {
        // アクセシビリティの設定
        // 注: 実際の視線トラッキングはiOSの設定で「AssistiveTouch」と
        // 「Dwell Control」を有効にする必要があります
    }
}

struct GazeTrackingButton: View {
    let label: String
    let isHovered: Bool
    let size: CGFloat

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(isHovered ? Color.blue : Color.red)
                .frame(width: size, height: size)
                .shadow(radius: isHovered ? 8 : 4)
                .animation(.easeInOut(duration: 0.3), value: isHovered)

            Text(label)
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .padding(4)
        }
    }
}

#Preview {
    ExecutionView(isPresented: .constant(true))
        .environmentObject({
            let state = AppState()
            state.buttons = [
                ButtonData(cellNumber: 1, orderNumber: 1),
                ButtonData(cellNumber: 5, orderNumber: 2),
                ButtonData(cellNumber: 10, orderNumber: 3)
            ]
            return state
        }())
}
