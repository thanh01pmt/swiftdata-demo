//
//  PersonDetailView.swift
//  SwiftDataDemo
//
//  Created by Antigravity on 10/5/26.
//

import SwiftUI
import SwiftData

struct PersonDetailView: View {
    @Bindable var person: Person
    
    var body: some View {
        Form {
            Section("Thông tin cá nhân") {
                TextField("Tên:", text: $person.name)
                TextField("Tuổi:", value: $person.age, format: .number)
            }
            
            Divider()
            
            Section("Hệ thống") {
                LabeledContent("Ngày tạo:") {
                    Text(person.createdAt, style: .date)
                }
                LabeledContent("Giờ tạo:") {
                    Text(person.createdAt, style: .time)
                }
            }
        }
        .formStyle(.grouped)
        .padding()
        .navigationTitle(person.name)
    }
}

#Preview {
    PersonDetailView(person: Person(name: "Nguyễn Văn A", age: 25))
}
