// MARK: Inheritance

// MARK: Step 1: Create a base class

 /*
  
      class Dish {
          let ingredients: [String]
          let name: String
      }
  
 */



// MARK: Step 2: Declare the properties private

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
      }
 
 */


// MARK: Step 3: Create a memberwise initializer

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
      }
 
 */


// MARK: Step 4: Define a method

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              
          }
      }
 
 */


// MARK: Step 5: Update the method body

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }
 
 */


// MARK: Step 6: Subclass the base class

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }

      class AppetizerDish: Dish {
          
      }
  
 */


// MARK: Step 7: Override the base class method

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }

      class AppetizerDish: Dish {
          override func printinfo() {
              print("Appetizer")
              
              // MARK: Note: Here, we provide additional information on the dissh category with a print statement and reuse the base class method implementation by calling the superclass method.
              
              super.printinfo()
          }
      }
  
 */


// MARK: Step 8: Create another child class

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }

      class AppetizerDish: Dish {
          override func printinfo() {
              print("Appetizer")
          
              super.printinfo()
          }
      }

      class MainDish: Dish {
          
      }
  
 */


// MARK: Step 9: Declare child classes as final

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }

  // MARK: NOTE: Making a class final means no other class can inherit from it. Since both subclasses aren't intented to be further subclassed, this is appropriate and general good practice
  
      final class AppetizerDish: Dish {
          override func printinfo() {
              print("Appetizer")
          
              super.printinfo()
          }
      }

      final class MainDish: Dish {
          
      }

  
 */

// MARK: Step 10: Create a for-loop

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }

      final class AppetizerDish: Dish {
          override func printinfo() {
              print("Appetizer")
          
              super.printinfo()
          }
      }

      final class MainDish: Dish {
          
      }

      for _ in 0..<5 {
          let randomNumber = Int.random(in: 0...1)
      }
  
 */


// MARK: Step 11: Create a random dish

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }

      final class AppetizerDish: Dish {
          override func printinfo() {
              print("Appetizer")
          
              super.printinfo()
          }
      }

      final class MainDish: Dish {
          
      }

      for _ in 0..<5 {
          let randomNumber = Int.random(in: 0...1)
          
          let dish: Dish

          if randomNumber == 0 {
              dish = AppetizerDish(
                  ingredients: [
                      "Margherita",
                      "Flatbread"
                  ],
                  name: "Marghetita Flatbread"
              )
          } else {
              dish = MainDish(
                  ingredients: [
                      "Spaghetti",
                      "Tomato Sauce"
                  ],
                  name: "Super Spaghetti"
              )
          }
      }
  
 */


// MARK: Step 12: Downncast using an if let statement

 /*
  
      class Dish {
          private let ingredients: [String]
          private let name: String
          
          init(ingredients: [String], name: String) {
              self.ingredients = ingredients
              self.name = name
          }
          
          func printinfo() {
              print("\(name)")
              print("\(ingredients)")
          }
      }

      final class AppetizerDish: Dish {
          override func printinfo() {
              print("Appetizer")
          
              super.printinfo()
          }
      }

      final class MainDish: Dish {
          
      }

      for _ in 0..<5 {
          let randomNumber = Int.random(in: 0...1)
          
          let dish: Dish

          if randomNumber == 0 {
              dish = AppetizerDish(
                  ingredients: [
                      "Margherita",
                      "Flatbread"
                  ],
                  name: "Marghetita Flatbread"
              )
          } else {
              dish = MainDish(
                  ingredients: [
                      "Spaghetti",
                      "Tomato Sauce"
                  ],
                  name: "Super Spaghetti"
              )
          }
          
          if let appetizerDish = dish as? AppetizerDish {
              appetizerDish.printinfo()
          }
      }
  
 */


// MARK: Step 13: Type check

class Dish {
    private let ingredients: [String]
    private let name: String
    
    init(ingredients: [String], name: String) {
        self.ingredients = ingredients
        self.name = name
    }
    
    func printinfo() {
        print("\(name)")
        print("\(ingredients)")
    }
}

final class AppetizerDish: Dish {
    override func printinfo() {
        print("Appetizer")
    
        super.printinfo()
    }
}

final class MainDish: Dish {
    
}

for _ in 0..<5 {
    let randomNumber = Int.random(in: 0...1)
    
    let dish: Dish

    if randomNumber == 0 {
        dish = AppetizerDish(
            ingredients: [
                "Margherita",
                "Flatbread"
            ],
            name: "Marghetita Flatbread"
        )
    } else {
        dish = MainDish(
            ingredients: [
                "Spaghetti",
                "Tomato Sauce"
            ],
            name: "Super Spaghetti"
        )
    }
    
    if let appetizerDish = dish as? AppetizerDish {
        appetizerDish.printinfo()
    }
    
    if dish is MainDish {
        print("Main Dish")
    }
}


// MARK: Step 14: Run the code

 /*
  
      ``` Main Dish
          Appetizer
          Marghetita Flatbread has ingredients ["Margherita", "Flatbread"]
          Main Dish
          Appetizer
          Marghetita Flatbread has ingredients ["Margherita", "Flatbread"]
          Main Dish
      ```
          
          MARK: NOTE: The output may differ due to randomization
            // Polymorphism/override berlaku hanya untuk method atu computed property BUKAN stored property
  
 */


