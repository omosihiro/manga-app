//
//  Models.swift
//  GazeTrackingDemo
//
//  データモデル定義
//

import Foundation
import SwiftUI

/// ボタンの位置情報を保持
struct ButtonData: Identifiable, Codable {
    let id: UUID
    let cellNumber: Int
    let orderNumber: Int
    var position: CGRect

    init(cellNumber: Int, orderNumber: Int, position: CGRect = .zero) {
        self.id = UUID()
        self.cellNumber = cellNumber
        self.orderNumber = orderNumber
        self.position = position
    }
}

/// アプリの状態管理
class AppState: ObservableObject {
    @Published var buttons: [ButtonData] = []
    @Published var selectedCells: Set<Int> = []

    func addSelectedCell(_ cellNumber: Int) {
        selectedCells.insert(cellNumber)
    }

    func removeSelectedCell(_ cellNumber: Int) {
        selectedCells.remove(cellNumber)
    }

    func saveButtons() {
        // 選択されたセルをボタンとして保存
        let sortedCells = selectedCells.sorted()
        buttons = sortedCells.enumerated().map { index, cellNumber in
            ButtonData(cellNumber: cellNumber, orderNumber: index + 1)
        }

        // UserDefaultsに保存
        if let encoded = try? JSONEncoder().encode(buttons) {
            UserDefaults.standard.set(encoded, forKey: "savedButtons")
        }
    }

    func loadButtons() {
        if let data = UserDefaults.standard.data(forKey: "savedButtons"),
           let decoded = try? JSONDecoder().decode([ButtonData].self, from: data) {
            buttons = decoded
        }
    }

    func clearSelection() {
        selectedCells.removeAll()
    }
}
