# 📘 Catatan Dasar OOP Swift  
## Inheritance, Superclass, Polymorphism, dan Type Casting

Catatan ini dibuat untuk pemula Swift agar memahami konsep OOP **secara simple**.


## 1️⃣ Istilah Penting (Versi Sangat Sederhana)

- **Superclass** → class induk (umum)
- **Subclass** → class anak (lebih spesifik)
- **Inheritance** → pewarisan (anak mewarisi induk)
- **Polymorphism** → satu tipe, perilaku bisa berbeda
- **Type Casting** → memastikan object sebenarnya bertipe apa

---

## 2️⃣ Superclass dan Subclass

### Contoh Dasar

```swift
class Vehicle {
    func move() {
        print("Bergerak")
    }
}
````

`Vehicle` adalah **Superclass**
Artinya: semua kendaraan bisa bergerak.

```swift
class Car: Vehicle {
    override func move() {
        print("Mobil jalan")
    }

    func honk() {
        print("Tin tin")
    }
}
```

`Car` adalah **Subclass** dari `Vehicle`

* `Car` mewarisi `move()`
* `Car` menambah method baru `honk()`
* `Car` mengganti perilaku `move()` (override)

---

## 3️⃣ Inheritance (Pewarisan)

Karena `Car` mewarisi `Vehicle`:

```swift
let car = Car()
car.move()   // Mobil jalan
car.honk()   // Tin tin
```

Subclass:

* Bisa pakai method induk
* Bisa menambah method sendiri
* Bisa mengganti (override) method induk

---

## 4️⃣ Polymorphism (Bagian Penting)

## Definisi
Polymorphism = **satu tipe**, tapi **perilakunya bisa berbeda**

🧠 Kenapa Disebut “Poly-morphism”?

- Poly = banyak
- Morphism = bentuk
#### Intinya: Satu bentuk (Vehicle), banyak perilaku (Car, Bike, dll)

#### Polymorphism terjadi ketika method yang sama, dipanggil lewat superclass, tapi dijalankan sesuai object aslinya. 

#### (Polymorphism = override method + parent type)
### Kode Penting

```swift
let v: Vehicle = Car()
```

Artinya:

* **Tipe variabel** → `Vehicle`
* **Object sebenarnya** → `Car`

Swift **tahu isinya Car**,
tapi **hanya menjamin API Vehicle**.

---

### Override Method (Polymorphism)

```swift
v.move()
```

Output:

```
Mobil jalan
```

📌 Kenapa?

* `move()` ada di superclass
* `move()` di-override di subclass
* Swift menjalankan versi milik object sebenarnya (`Car`)

➡️ Ini disebut **Polymorphism**

---

## 5️⃣ Kenapa Method Subclass Error?

```swift
v.honk() // ❌ ERROR
```

Kenapa error?

* `v` bertipe `Vehicle`
* `Vehicle` tidak punya `honk()`

📌 Walaupun isinya `Car`,
Swift **tidak menebak method tambahan**.

---

## 6️⃣ Type Casting Masuk di Sini

Kalau ingin pakai method khusus subclass:

```swift
if let car = v as? Car {
    car.honk()
}
```

Artinya:

* “Coba jadikan `v` sebagai `Car`”
* Kalau berhasil → panggil `honk()`
* Kalau gagal → tidak crash

📌 `as?` = cara AMAN

---

## 7️⃣ Ringkasan Penting (WAJIB INGAT)

### 1 Kalimat Kunci

> Swift menjalankan **override method** berdasarkan object asli,
> tapi hanya mengizinkan method berdasarkan tipe variabel.

---

### Tabel Ringkas

| Kasus                  | Perlu Type Casting |
| ---------------------- | ------------------ |
| Method di superclass   | ❌                  |
| Method override        | ❌                  |
| Method khusus subclass | ✅                  |

---

## 8️⃣ Contoh Lengkap (Final)

```swift
class Animal {
    func sound() {
        print("Suara hewan")
    }
}

class Cat: Animal {
    override func sound() {
        print("Meong")
    }

    func scratch() {
        print("Cakar")
    }
}

let a: Animal = Cat()

a.sound()      // Meong
a.scratch()    // ❌ Error

if let cat = a as? Cat {
    cat.scratch() // ✅
}
```

---

## 9️⃣ Kesimpulan Akhir

* Inheritance → berbagi perilaku
* Polymorphism → satu tipe, aksi berbeda
* Swift disiplin → tidak menebak subclass
* Method tambahan → butuh type casting

---

## ✅ Checklist Pemahaman

Jika sudah paham ini, berarti harapannya sudah menguasai OOP dasar Swift:

* [x] Superclass vs Subclass
* [x] Override method
* [x] Polymorphism
* [x] Kenapa type casting dibutuhkan

