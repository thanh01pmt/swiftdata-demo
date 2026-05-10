//
//  AddPersonView.swift
//  SwiftDataDemo
//
//  Created by Tony Pham on 10/5/26.
//

import SwiftUI
import SwiftData


struct AddPersonView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var name = ""
    @State private var age = 20
    
    
    var isFormValid: Bool { !name.trimmingCharacters(in: .whitespaces).isEmpty }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Thông tin") {
                    TextField("Tên", text: $name)
                    Stepper("Tuổi: \(age)", value: $age, in: 0...120)
                }
            }
            .navigationTitle("Thêm người")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Huỷ") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lưu") {
                        savePerson()
                        dismiss()
                    }
                    .disabled(!isFormValid)
                }
            }
        }
    }
    
    func savePerson() {
        let person = Person(name: name, age: age)
        modelContext.insert(person)
        // Không cần gọi .save() — SwiftData tự autosave khi dismiss
    }
}
