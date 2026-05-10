//
//  SwiftDataDemoApp.swift
//  SwiftDataDemo
//
//  Created by Tony Pham on 10/5/26.
//

import SwiftUI
import SwiftData

@main
struct SwiftDataDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Person.self])
        }
    }
}
