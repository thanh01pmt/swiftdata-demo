//
//  DemoData.swift
//  SwiftDataDemo
//
//  Created by Antigravity on 10/5/26.
//

import Foundation
import SwiftData

struct DemoData {
    static func generate100People(in context: ModelContext) {
        let hoList = ["Nguyễn", "Trần", "Lê", "Phạm", "Hoàng", "Huỳnh", "Phan", "Vũ", "Võ", "Đặng", "Bùi", "Đỗ", "Hồ", "Ngô", "Dương", "Lý"]
        let tenLotList = ["Văn", "Thị", "Hồng", "Minh", "Đức", "Ngọc", "Hoài", "Khánh", "Anh", "Tuấn", "Thành", "Quang", "Huy", "Nam", "Sơn", "Tùng"]
        let tenList = ["Anh", "Bình", "Chi", "Dũng", "Duy", "Giang", "Hải", "Hương", "Khoa", "Linh", "Minh", "Nam", "Oanh", "Phong", "Quân", "Sơn", "Tâm", "Trang", "Tuấn", "Việt", "Yến"]
        
        for _ in 1...100 {
            let ho = hoList.randomElement() ?? "Nguyễn"
            let tenLot = tenLotList.randomElement() ?? "Văn"
            let ten = tenList.randomElement() ?? "An"
            let fullName = "\(ho) \(tenLot) \(ten)"
            
            let randomAge = Int.random(in: 7...28)
            
            let person = Person(name: fullName, age: randomAge)
            context.insert(person)
        }
        
        // SwiftData sẽ tự động autosave
    }
}
