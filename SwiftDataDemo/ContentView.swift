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
                Button("Thêm", systemImage: "plus") {
                    showingAddSheet = true
                }
            }
        } detail: {
            if let person = selectedPerson {
                PersonDetailView(person: person)
            } else {
                ContentUnavailableView("Chọn một người", systemImage: "person.fill", description: Text("Chọn một người từ danh sách để xem chi tiết."))
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            // ✅ Không truyền modelContext — AddPersonView tự lấy từ Environment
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
