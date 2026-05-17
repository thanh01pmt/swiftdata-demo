# Hướng dẫn Swift Data & Giải thích Code

## 1. Tóm tắt kiến thức Swift Data (Cheatsheet)

Swift Data là framework hiện đại của Apple để quản lý dữ liệu (thay thế Core Data). Dưới đây là các khái niệm cốt lõi:

### Khai báo Model
Sử dụng macro `@Model` trên một class.
```swift
import SwiftData

@Model
class Person {
    var name: String
    var age: Int
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}
```

### Cấu hình Container
Thường đặt ở file App để khởi tạo vùng lưu trữ.
```swift
@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Person.self])
        }
    }
}
```

### Truy vấn dữ liệu (Read)
Sử dụng `@Query` trong View để lấy dữ liệu.
```swift
@Query private var people: [Person]
// Hoặc có sắp xếp:
@Query(sort: \Person.name) private var people: [Person]
```

### Thao tác dữ liệu (Create, Update, Delete)
Sử dụng `@Environment(\.modelContext)` để lấy context quản lý dữ liệu.

- **Create**: `modelContext.insert(newObject)`
- **Delete**: `modelContext.delete(object)`
- **Update**: Chỉ cần thay đổi thuộc tính của object (kết hợp với `@Bindable`), Swift Data tự động lưu.

---

## 2. Giải thích ứng dụng trong dự án SwiftDataDemo

Dự án này áp dụng đầy đủ các thao tác CRUD với Swift Data. Dưới đây là chi tiết từng bước:

### Khởi tạo Model & Cấu hình
- **File**: `Model.swift`
  Định nghĩa class `Person` với macro `@Model`.
- **File**: `SwiftDataDemoApp.swift`
  Gắn `.modelContainer(for: [Person.self])` vào `ContentView` để cấp quyền truy cập database cho toàn bộ ứng dụng.

### Chi tiết CRUD trong app:

#### 🟢 CREATE (Thêm mới)
- **Nơi thực hiện**: `AddPersonView.swift`
- **Cách hoạt động**:
  Lấy `modelContext` từ Environment. Khi người dùng nhấn "Lưu", một instance mới của `Person` được tạo và đưa vào context qua lệnh `insert`.
```swift
@Environment(\.modelContext) private var modelContext

func savePerson() {
    let person = Person(name: name, age: age)
    modelContext.insert(person) // Thêm vào DB
    // SwiftData tự động autosave khi view biến mất (dismiss)
}
```

#### 🔵 READ (Đọc dữ liệu)
- **Nơi thực hiện**: `ContentView.swift`
- **Cách hoạt động**:
  Sử dụng `@Query` để tự động lấy toàn bộ danh sách `Person` từ database. Danh sách này là "live", tự động cập nhật UI khi DB thay đổi.
```swift
@Query private var people: [Person]
```

#### 🟡 UPDATE (Cập nhật)
- **Nơi thực hiện**: `PersonDetailView.swift`
- **Cách hoạt động**:
  Sử dụng `@Bindable` để liên kết trực tiếp dữ liệu từ model vào các `TextField`. Khi người dùng gõ thay đổi, dữ liệu được cập nhật thẳng vào DB mà không cần lệnh save thủ công.
```swift
@Bindable var person: Person

// Trong View:
TextField("Tên:", text: $person.name) // Tự động lưu khi sửa
```

#### 🔴 DELETE (Xóa)
- **Nơi thực hiện**: `ContentView.swift`
- **Cách hoạt động**:
  Sử dụng hàm `.onDelete` trên List và gọi `modelContext.delete`.
```swift
func deleteItems(at offsets: IndexSet) {
    for index in offsets {
        modelContext.delete(people[index]) // Xóa khỏi DB
    }
}
```
