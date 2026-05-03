//
//  AddTaskView.swift
//  AppList
//
//  Created by Berg Limma on 26/04/26.
//

import SwiftUI

struct AddTaskView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var text: String = ""

    var onSave: (String) -> Void

    var body: some View {
        VStack(spacing: 20) {

            Text("Novo Item")
                .font(.title2).bold()

            TextEditor(text: $text)
                .frame(height: 180)
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .shadow(radius: 4)
                .padding(.horizontal)

            Button("Salvar") {
                onSave(text)
                dismiss()
            }
            .frame(width: 140, height: 48)
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(12)

            Spacer()
        }
        .padding(.top, 20)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}
