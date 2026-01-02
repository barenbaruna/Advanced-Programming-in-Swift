// MARK: Work with raw and assosiated values

// Step 1: Create an enumeration to represent ingredients of a meal

 /*
  
  MARK: Tips: Remember that when defining an enumeration, its name should be singular rather than plural
  
  enum Ingredient {
      
  }
  
 */



// MARK: Step 2: Add cases inside the enumeration

 /*
  
      enum Ingredient: {
          case chicken
          case lettuce
          case croutons
      }
 
 */


// MARK: Step 3: Make enumeration cases more descriptive

 /*
      enum Ingredient: String {
          case chicken = "Free Range Chicken"
          case lettuce = "Romaine Lettuce"
          case croutons = "Salted Croutons"
      }
  
  // MARK: Recall that by making enumeration extend a certain type like [String]. We can assign a custom value of type extended to each case, like text.
 */


// MARK: Step 4: Create a new constant to hold one of the enumeration case



 /*
    MARK: Tips: Remember when accessing the enumeration value, you must use the name of the enumeration followed by the name of its case separated by a dot (this is known as using dot syntax)
  
      enum Ingredient: String {
          case chicken = "Free Range Chicken"
          case lettuce = "Romaine Lettuce"
          case croutons = "Salted Croutons"
      }

      let ingredient = Ingredient.lettuce
 */


// MARK: Step 5: Create a switch statement to print information

 /*
  
      enum Ingredient: String {
          case chicken = "Free Range Chicken"
          case lettuce = "Romaine Lettuce"
          case croutons = "Salted Croutons"
      }

      let ingredient = Ingredient.lettuce

      // MARK: Define switch and pass the ingredien constant as a parameter
  
      switch ingredient {
          case .chicken: print("Our meals tastes better with \(ingredient.rawValue) to raise the quality.")
          case .lettuce: print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces.")
          case .croutons: print("Our \(ingredient.rawValue) make sure we do not have to use additional salt in our salads.")
      }
  
     // MARK: Remember that to print the [String] value of the enumeration, it must be accessed through its [rawValue] property
 
 */


// MARK: Step 6: Run the code and review the output

 /*
  
      enum Ingredient: String {
          case chicken = "Free Range Chicken"
          case lettuce = "Romaine Lettuce"
          case croutons = "Salted Croutons"
      }

      let ingredient = Ingredient.lettuce

      // MARK: Note: If the lettuce enumeration case did not have a raw value assigned to it, the output would have been [lettuce] instead [Romaine Lettuce

      switch ingredient {
          case .chicken: print("Our meals tastes better with \(ingredient.rawValue) to raise the quality.")
          case .lettuce: print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces.")
          case .croutons: print("Our \(ingredient.rawValue) make sure we do not have to use additional salt in our salads.")
      }
  
 */


// MARK: Step 7: Create a new enumeration to represent the allergens

 /*
  
      enum Ingredient: String {
          case chicken = "Free Range Chicken"
          case lettuce = "Romaine Lettuce"
          case croutons = "Salted Croutons"
      }

      let ingredient = Ingredient.lettuce

      switch ingredient {
          case .chicken: print("Our meals tastes better with \(ingredient.rawValue) to raise the quality.")
          case .lettuce: print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces.")
          case .croutons: print("Our \(ingredient.rawValue) make sure we do not have to use additional salt in our salads.")
      }


      // MARK: Remember that the associated value is captured when the enumeration is initialized and can be used later.

      enum RecipeInformation {
          case allergens(information: String)
      }
  
 */

// MARK: Step 8: Define a constant to represent the recipe information

enum Ingredient: String {
    case chicken = "Free Range Chicken"
    case lettuce = "Romaine Lettuce"
    case croutons = "Salted Croutons"
}

let ingredient = Ingredient.lettuce

switch ingredient {
    case .chicken: print("Our meals tastes better with \(ingredient.rawValue) to raise the quality.")
    case .lettuce: print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces.")
    case .croutons: print("Our \(ingredient.rawValue) make sure we do not have to use additional salt in our salads.")
}

enum RecipeInformation {
    case allergens(information: String)
}

let recipeInformation = RecipeInformation.allergens(information: "Peanuts, Milk, and Gluten")

// MARK: Step 9: Create a switch statement to print the allergens information

switch recipeInformation {
    case .allergens(let information): print("The meal includes the following allergens: \(information).")
}


// Latihan
enum Table: String {
    case Indoors
    case Outdoors = "makan"
    var description: String {
        switch self {
            case .Indoors: return "Use Indoors"
            case .Outdoors: return "Use Outdoors"
        }
    }
}

let table = Table.Indoors

print(table.description)
