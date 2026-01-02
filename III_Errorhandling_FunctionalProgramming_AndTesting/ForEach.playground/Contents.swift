// MARK: For Each

// MARK: What is the forEach function

 /*
  
  - [forEach] is dedicated method tha loops over each elemen in an array or dictionary and doses something with it.
  
  array.forEach { element in
        // Do something with an element
  }
  
  - The [forEach] function takes a [closure] that iterates over each element of an array
  
 */


// MARK: Why use forEach over the for or while loop?

 /*
  
  - The answer is functional programming. Instead of saving the results in variables to use them in for loops, we can add a [foreach] function to a chain to reduce the amount of code needed to achieve the same result.
  
  - In summarize, when we have multiple function calls chained and we need to iterate over elements at some point, instead of saving result to serveral variables and writing [for-in] loops, we can add [forEach] to the chain of functions. This will simplify our code
  
  - But we can't skip elements while using the [forEach] function.
 
 */


// MARK: Functional programming: for in loop vs forEachfunction

let donationsinInformation = ["Baren" : 56, "Tom": 15, "Charlie": 104]

let donationText = donationsinInformation.map { "\($0.key) has donated \($0.value) dollars so far."}

for text in donationText {
    print(text)
}


// We can optimized using functional programming and forEach function instead of a for-in loop.

donationsinInformation.map { "\($0.key) has donated \($0.value) dollars so far."}
    .forEach { print($0)}


func sum(n: Int) -> Int {
    if n == 0 {
        return 0
    }
    
    return n + sum(n: n - 1)
}

let result = sum(n: 6)
print(result)
