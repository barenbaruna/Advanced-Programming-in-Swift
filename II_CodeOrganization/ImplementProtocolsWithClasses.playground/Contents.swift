// MARK: Implement Protocols with Classes

// MARK: Step 1: Define a custom protocol

 /*
  
      protocol Dish {
          
      }
  
 */


// MARK: Step 2: Define protocol requirements

 /*
  
      protocol Dish {
          var name: String { get }
          var preparationMinutes: Int { get set }
      }
 
 */


// MARK: Step 3: Define protocol methods requirements

 /*
  
      protocol Dish {
          var name: String { get }
          var preparationMinutes: Int { get set }
          
          func prepare()
          func plate(artisticLevel: Int)
      }
 
 */


// MARK: Step 4: Adopt the custom protocol in a class

 /*
  
      protocol Dish {
          var name: String { get }
          var preparationMinutes: Int { get set }
          
          func prepare()
          func plate(artisticLevel: Int)
      }

      class MainDish: Dish {
          
      }
 
 */


// MARK: Step 5: Conform to the protocol properties requirements

 /*
  
      protocol Dish {
          var name: String { get }
          var preparationMinutes: Int { get set }
          
          func prepare()
          func plate(artisticLevel: Int)
      }

      class MainDish: Dish {
          let name: String
          var preparationMinutes: Int
      }
 
 */


// MARK: Step 6: Create a memberwise initializer

 /*
  
      protocol Dish {
          var name: String { get }
          var preparationMinutes: Int { get set }
          
          func prepare()
          func plate(artisticLevel: Int)
      }

      class MainDish: Dish {
          let name: String
          var preparationMinutes: Int
          
          init(name: String, preparationMinutes: Int) {
              self.name = name
              self.preparationMinutes = preparationMinutes
          }
      }
  
 */

// MARK: Step 7: Conform to the protocol methods requirements

 /*
  
      protocol Dish {
          var name: String { get }
          var preparationMinutes: Int { get set }
          
          func prepare()
          func plate(artisticLevel: Int)
      }

      class MainDish: Dish {
          let name: String
          var preparationMinutes: Int
          
          init(name: String, preparationMinutes: Int) {
              self.name = name
              self.preparationMinutes = preparationMinutes
          }
          
          func prepare() {
              print("Preparing \(name) for \(preparationMinutes) minutes.")
          }
          
          func plate(artisticLevel: Int) {
              print("Plating artistic level: \(artisticLevel)")
          }
          
      }
  
 */

// MARK: Step 8: Instantiate a MainDish class instance
protocol Dish {
    var name: String { get }
    var preparationMinutes: Int { get set }
    
    func prepare()
    func plate(artisticLevel: Int)
}

class MainDish: Dish {
    let name: String
    var preparationMinutes: Int
    
    init(name: String, preparationMinutes: Int) {
        self.name = name
        self.preparationMinutes = preparationMinutes
    }
    
    func prepare() {
        print("Preparing \(name) for \(preparationMinutes) minutes.")
    }
    
    func plate(artisticLevel: Int) {
        print("Plating artistic level: \(artisticLevel)")
    }
}

let superSpaghetti = MainDish(
    name: "Super Spaghetti",
    preparationMinutes: 35
)

// MARK: Step 9: Calling the prepare method
superSpaghetti.prepare()


// MARK: Step 10: Calling the plate(artisticLevel:) method
superSpaghetti.plate(artisticLevel: 10)


protocol SuperDish {
    var name: String? { get }
    func prepare()
}

struct DessertDish: SuperDish {
    var name: String?
    
    func prepare() {
        
    }
}
