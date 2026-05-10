//
//  Person.swift
//  SwiftDataDemo
//
//  Created by Tony Pham on 10/5/26.
//

import Foundation
import SwiftData

@Model
class Person {
    var name: String
    var age: Int
    var createdAt: Date
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
        self.createdAt = Date()
    }
}

@Model
class Vehicle {
    var make: String
    var model: String
    var year: Int
    var createdAt: Date
    
    init(make: String, model: String, year: Int, createdAt: Date) {
        self.make = make
        self.model = model
        self.year = year
        self.createdAt = createdAt
    }
}
