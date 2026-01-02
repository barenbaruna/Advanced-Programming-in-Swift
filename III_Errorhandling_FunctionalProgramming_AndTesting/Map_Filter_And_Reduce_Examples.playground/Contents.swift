// MARK: Map, Filter, and Reduce Examples

// MARK: Map

 /*
    Mapping is the process of converting an array from one type to another.
  
    One such example would be to extract the [id] from the [User] object from the code below:
  
 */

struct User {
    let id: Int
    let name: String
    let adress: String
}

let users = [
    User(id: 1, name: "Baren", adress: "Menteng"),
    User(id: 2, name: "Baruna", adress: "Saudara")
]

// We can convert user's array to an array containing users id
let usersIds = users.map { user in
    return user.id
}

// The result of that would be the following array: [1, 2] holding the [id] values of each user
print("--- Using no-Shorthand argument ---")
print(usersIds)
print(type(of: usersIds)) // Array<Int>

// The shorter version of the map closure would be using [$0] default paramater representing the user instead of defining explicit [user] constant in closure as follows:

print("--- Using Shorthand argument ---")
let usersIds2 = users.map { $0.id }
print(usersIds2)
print(type(of: usersIds2)) // Array<Int>

// MARK: Compact Map

 /*
  [compactMap] is special type of [map] that discards any [nil] values. Its very useful if an object converstion function could produce nil. In this case, homever, we only want the non-nil values in the resulting array.
 */

import Foundation
let urlsAsString = ["https://www.google.com", "not a valid url"]
let urlsOrNil = urlsAsString.map { URL(string: $0) }
let urls = urlsAsString.compactMap { URL(string: $0) }

print("--- compact Map ---")
print(urlsOrNil)
print(type(of: urlsOrNil)) // Array<Optional<URL>>
print(urls)
print(type(of: urls)) // Array<URL>

// MARK: Flat Map

 /*
  
  [flatMap] is another special type of [map] that is useful in the following cases:
  - The mapping closure returns an array of elements rather than just a single element, and
  - The final resulting array must be a one-dimensional array, This means that there must not be an array inside of an array.
 
 */

struct User2 {
    let id: Int
    let name: String
    let languages: [String]
}

let users2 = [
    User2(id: 1, name: "Baren", languages: ["English", "German"]),
    User2(id: 2, name: "Baruna", languages: ["Arabic", "Russian"])
]

let allLanguages = users2.flatMap { $0.languages }

print("--- Flat Map ---")
print(allLanguages)
print(type(of: allLanguages)) // Array<String>

// MARK: Filter

 /*
  
  When using [filter] function an array, items are filtered or removed from the array. This returns a smaller array with the same types of elements. Its very convenient to use [filter] to separate the same types of elements by certain condition.
 
 */


struct Article {
    let tittle: String
    let isPublished: Bool
}

let articles = [
    Article(tittle: "Breaking News", isPublished: true),
    Article(tittle: "Local News", isPublished: true),
    Article(tittle: "Unconformed", isPublished: false)
]


let unpublishedArticles = articles.filter { $0.isPublished == false }
print(unpublishedArticles)
print(type(of: unpublishedArticles)) // Array<Article>

// MARK: Reduce

 /*
  
  - The [reduce] function lets us combine an array of elements into a single value. Call the [reduce]
  function and [give it an initial value]. The closure is then called on each element of an array.
  
  - As the [reduce] closure has two arguments. The first argumen becomes an initial value, and the second
  argument becomes the value of the first element. With each next closure call, the first argument becomes
  the result of the previous call while the second argument keeps representing each elemen of an array
 
 */

// Examples, we want to write an algorithm to get the sum of all the numbers inside an array. We might end up using a for loop to achieve this initially with the following code below:

let numbers = [1, 4, 65, 3, -1]
var sum = 0

for i in numbers {
    sum += i
}

print("--- Reduce ---")
print(sum)
print(type(of: sum)) // Int

// We can use reduce
let sum2 = numbers
    .reduce(0) {$0 + $1}

print(sum2)
print(type(of: sum2)) // Int


// MARK: NOTE SUMMARY: compactMap = Map, but [compactMap] additionally discard any nil values from the resulting array. [flatMap] produces a single dimension array, which means flattens an array to be single dimension.
