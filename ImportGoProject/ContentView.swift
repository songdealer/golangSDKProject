//
//  ContentView.swift
//  ImportGoProject
//
//  Created by user on 2/11/26.
//

import SwiftUI
import GoSDK

struct ContentView: View {
    @State private var firstValueText = ""
    @State private var secondValueText = ""
    @State private var resultText: String = ""

    var body: some View {
        VStack(spacing: 16) {
            
            HStack {
                numberField(title: "첫번째 값", text: $firstValueText)
                numberField(title: "두번째 값", text: $secondValueText)
            }

            HStack(spacing: 12) {
                operationButton(title: "더하기", operation: .add)
                operationButton(title: "빼기", operation: .subtract)
            }

            if !resultText.isEmpty {
                Text("결과: \(resultText)")
                    .font(.headline)
            }
        }
        .padding()
    }
}

// MARK: - Subviews & Helpers
extension ContentView {

    enum Operation {
        case add
        case subtract

        var method: (Int, Int) -> Int {
            switch self {
            case .add: return GosdkAdd
            case .subtract: return GosdkSubtract
            }
        }
    }

    func numberField(title: String, text: Binding<String>) -> some View {
        TextField(title, text: text)
            .keyboardType(.numberPad)
            .textFieldStyle(.roundedBorder)
    }

    func operationButton(title: String, operation: Operation) -> some View {
        Button(title) {
            execute(operation: operation)
        }
        .buttonStyle(.borderedProminent)
        .disabled(!isValidInput)
    }

    var isValidInput: Bool {
        Int(firstValueText) != nil && Int(secondValueText) != nil
    }

    func execute(operation: Operation) {
        guard
            let first = Int(firstValueText),
            let second = Int(secondValueText)
        else {
            resultText = "잘못된 입력"
            return
        }

        let result = operation.method(first, second)
        resultText = String(result)
    }
}

#Preview {
    ContentView()
}
