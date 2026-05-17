# Hướng dẫn Lọc (Filter) và Nhóm (Group) trong SwiftData

Tài liệu này hướng dẫn chi tiết cách thực hiện Lọc và Nhóm dữ liệu trong SwiftData, dựa trên bối cảnh mô hình `Person` (gồm `name` và `age`) trong ứng dụng của bạn.

---

## 1. Cơ chế Lọc (Filtering) trong SwiftData

SwiftData sử dụng macro `#Predicate` để lọc dữ liệu trực tiếp từ database. Đây là một cơ chế an toàn kiểu (type-safe) và tối ưu hiệu năng.

### 1.1 Lọc tĩnh (Static Filter)
Sử dụng khi điều kiện lọc là cố định và không thay đổi theo tương tác của người dùng. Bạn khai báo điều kiện ngay trong `@Query`.

**Ví dụ: Lọc ra những người từ 18 tuổi trở lên**
```swift
@Query(filter: #Predicate<Person> { $0.age >= 18 }, sort: \Person.name) 
private var adults: [Person]
```

**Giải thích chi tiết cú pháp:**
- `@Query`: Là Property Wrapper của SwiftData, tự động theo dõi database và cập nhật UI khi dữ liệu thay đổi.
- `filter:`: Tham số nhận vào một `#Predicate` để lọc dữ liệu.
- `#Predicate<Person>`: Macro tạo bộ lọc an toàn (type-safe). `<Person>` xác định kiểu dữ liệu của Model cần lọc.
- `{ $0.age >= 18 }`: Khối lệnh điều kiện. `$0` đại diện cho từng đối tượng `Person` đang được xét. Đoạn này nghĩa là "chỉ lấy những người có `age` lớn hơn hoặc bằng 18".
- `sort: \Person.name`: Sắp xếp kết quả theo thuộc tính `name` của class `Person` (mặc định tăng dần A-Z).

*Lưu ý: Biểu thức bên trong `#Predicate` bị giới hạn. Bạn chỉ có thể dùng các phép toán cơ bản, so sánh chuỗi, và các thuộc tính cơ bản của Model.*

### 1.2 Lọc động (Dynamic Filter - Ví dụ: Thanh tìm kiếm)
Trong SwiftUI, `@Query` được khởi tạo cùng lúc với View nên không thể dễ dàng thay đổi điều kiện lọc (Predicate) khi người dùng gõ vào thanh tìm kiếm. 

Cách phổ biến và chuẩn nhất là **tách danh sách ra một View con** và truyền chuỗi tìm kiếm vào để khởi tạo lại Query.

**Bước 1: Tạo View con nhận từ khóa tìm kiếm**
```swift
import SwiftUI
import SwiftData

struct PersonListView: View {
    @Query private var people: [Person]
    
    init(searchText: String) {
        // Khởi tạo Predicate dựa trên searchText
        let predicate = #Predicate<Person> { person in
            if searchText.isEmpty {
                return true // Hiển thị tất cả nếu rỗng
            } else {
                // Lọc không phân biệt hoa thường
                return person.name.localizedStandardContains(searchText)
            }
        }
        // Khởi tạo lại Query với Predicate mới
        _people = Query(filter: predicate, sort: \Person.name)
    }
    
    var body: some View {
        List(people) { person in
            VStack(alignment: .leading) {
                Text(person.name).font(.headline)
                Text("\(person.age) tuổi").font(.subheadline)
            }
        }
    }
}
```

**Bước 2: Sử dụng ở View cha (Ví dụ: `ContentView`)**
```swift
struct ContentView: View {
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            PersonListView(searchText: searchText)
                .searchable(text: $searchText, prompt: "Tìm tên...")
                .navigationTitle("Danh sách")
        }
    }
}
```

---

## 2. Cơ chế Nhóm (Grouping) trong SwiftData

Hiện tại, SwiftData **chưa hỗ trợ** trực tiếp lệnh "Group By" ở mức Database để trả về một Dictionary (như Core Data ngày xưa). 

Vì vậy, giải pháp chuẩn hiện tại là: **Lấy toàn bộ dữ liệu về và thực hiện nhóm trên bộ nhớ (In-Memory) bằng Swift.**

### 2.1 Nhóm theo chữ cái đầu của Tên
Chúng ta sẽ sử dụng hàm `Dictionary(grouping:by:)` có sẵn của Swift để nhóm danh sách `people` lấy từ `@Query`.

**Cách thực hiện trong View:**
```swift
struct ContentView: View {
    @Query(sort: \Person.name) private var people: [Person]
    
    // 1. Tạo một computed property để nhóm dữ liệu
    var groupedPeople: [String: [Person]] {
        Dictionary(grouping: people) { person in
            // Lấy chữ cái đầu tiên, viết hoa
            String(person.name.prefix(1)).uppercased()
        }
    }
    
    // 2. Lấy danh sách các key đã sắp xếp (A, B, C...)
    var sections: [String] {
        groupedPeople.keys.sorted()
    }
    
    var body: some View {
        List {
            // 3. Duyệt qua từng Section
            ForEach(sections, id: \.self) { key in
                Section(header: Text(key)) {
                    // 4. Duyệt qua danh sách người thuộc Section đó
                    ForEach(groupedPeople[key] ?? []) { person in
                        Text(person.name)
                    }
                }
            }
        }
    }
}
```

**Giải thích chi tiết cú pháp nhóm:**
- `Dictionary(grouping: people)`: Hàm khởi tạo một Dictionary bằng cách nhóm mảng `people`.
- `{ person in String(person.name.prefix(1)).uppercased() }`: Closure này định nghĩa tiêu chí để nhóm (Group Key). Ở đây ta lấy chữ cái đầu của tên và viết hoa để làm Key.
- Kết quả là một Dictionary kiểu `[String: [Person]]` (Ví dụ: `["A": [Person("An"), Person("Anh")], "B": [Person("Bình")]]`).
- `groupedPeople.keys.sorted()`: Lấy danh sách các Key (A, B, C...) và sắp xếp chúng để hiển thị đúng thứ tự trên UI.
```

### 2.2 Nhóm theo Khoảng Tuổi (Ví dụ: Trẻ em, Người lớn)
Bạn cũng có thể định nghĩa logic nhóm phức tạp hơn bằng cách dùng Enum.

```swift
enum AgeGroup: String, CaseIterable {
    case child = "Trẻ em (Dưới 18)"
    case adult = "Người lớn (18 - 59)"
    case senior = "Người cao tuổi (Từ 60)"
}

// Trong View:
var groupedByAge: [AgeGroup: [Person]] {
    Dictionary(grouping: people) { person in
        if person.age < 18 { return .child }
        else if person.age < 60 { return .adult }
        else { return .senior }
    }
}
```

---

## 💡 Tổng kết (Best Practices)
1. **Lọc (Filter)**: Luôn ưu tiên dùng `#Predicate` trong `@Query` để database xử lý, giúp tiết kiệm RAM và tối ưu tốc độ.
2. **Nhóm (Group)**: Lấy dữ liệu về rồi dùng `Dictionary(grouping:)` để chia Section trên UI. Đừng lo lắng về hiệu năng trừ khi danh sách của bạn lên tới hàng chục ngàn phần tử.
