// MARK: Create a set


// MARK: Step 1: Declare sets for each booking method

let reservationsInPerson: Set<String> = ["000-345-3441", "000-325-3443"]

let reservationsOverPhone: Set<String> = ["000-345-6223", "000-345-7223"]

let reservationsOverInternet: Set<String> = ["000-345-3443", "000-345-5223"]


// MARK: Step 2: Combine all the sets into a single set

// NOTE: If any two sets we combined using [union] contain the same phone number, the resulting set will only contain a single copy of the same number as all the elements within the set have to be unique.

let inPersonAndOverPhone = reservationsInPerson.union(reservationsOverPhone)

print(inPersonAndOverPhone)

var allPhoneNumbers = inPersonAndOverPhone.union(reservationsOverInternet)

print(allPhoneNumbers)


// MARK: Step 3: Create a Set for the reservation codes

var confirmationCodes: Set = ["LL3450", "LL3451", "LL3452", "LL3453", "LL3454"] // Type Inference. Swift tau Set nya bertipe String


// MARK: Step 4: Compare the number of codes to the number of phone numbers

print("The number of all Phone Numbers: \(allPhoneNumbers.count) and the number of Confirmation Codes:  \(confirmationCodes.count)")

// MARK: Step 5:  Insert more confirmation codes if it is less than phone numbers

//  Note: Remember to use the [insert] method on the [Set] when we need to expand it with new values

confirmationCodes.insert("LL3455")
print(confirmationCodes)

 
// MARK: Step 6: Remove the confitmation code and phone number for canceled reservations

allPhoneNumbers.remove("000-325-3443")

print(allPhoneNumbers)

confirmationCodes.remove("LL3455")

print(confirmationCodes)


var mySet: Set<String> = []

// Latihan
enum Week: Int, CaseIterable {
    case Monday = 1
    case Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday
}

for day in Week.allCases {
    print("\(day) is day \(day.rawValue) of the week")
}

// Latihan
enum PastaTypes: Int {
    case baren
    case baruna
    case harahap
    case medan
}

print(PastaTypes.baruna.rawValue) // Tanpa nilai awal akan otomatis memberi nilai mulai dari 0, jadi outputnya 1
