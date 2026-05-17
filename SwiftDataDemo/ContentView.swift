//
//  ContentView.swift
//  SwiftDataDemo
//
//  Created by Tony Pham on 10/5/26.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var people: [Person]
    
    @State private var selectedPerson: Person?
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationSplitView {
            List(selection: $selectedPerson) {
                ForEach(people) { person in
                    NavigationLink(value: person) {
                        VStack(alignment: .leading) {
                            Text(person.name).font(.headline)
                            Text("\(person.age) tuổi").font(.subheadline).foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("Danh sách")
            .toolbar {
                Button {
                    DemoData.generate100People(in: modelContext)
                } label: {
                    Label("Tạo 100 mẫu", systemImage: "person.3.fill")
                }
                
                Button("Thêm", systemImage: "plus") {
                    showingAddSheet = true
                }
            }
        } detail: {
            NavigationStack {
                if let person = selectedPerson {
                    PersonDetailView(person: person)
                        .id(person.id) // Buộc SwiftUI tạo View mới khi đổi người, tránh dùng lại memory cũ
                } else {
                    ContentUnavailableView("Chọn một người", systemImage: "person.fill", description: Text("Chọn một người từ danh sách để xem chi tiết."))
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            AddPersonView()
        }
    }
    
    func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(people[index])
        }
    }
}


#Preview {
    ContentView()
}
