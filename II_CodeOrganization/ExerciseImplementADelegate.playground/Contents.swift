// MARK: Implement a delegate

// MARK: Step 1: Create the Driver Protocol

 /*
  
      protocol Driver {
          var name: String { get }
          func driveToDestination(_ destination: String, with food: String)
      }
  
 */


// MARK: Step 2: Create the DeliveryDriver Class

 /*
  
      protocol Driver {
          var name: String { get }
          func driveToDestination(_ destination: String, with food: String)
      }

      class DeliveryDriver: Driver {
          let name: String
          
          init(name: String) {
              self.name = name
          }
          
          func driveToDestination(_ destination: String, with food: String) {
              print("\(name) is driving to \(destination) to deliver \(food).")
          }
      }
 
 */


// MARK: Step 3: Create the LittleLemon Class

 /*
  
  // MARK: Remember: [A class] is like a blueprint. And [instance] is the actual object we create from that blueprint

  protocol Driver {
      var name: String { get }
      func driveToDestination(_ destination: String, with food: String)
  }

  class DeliveryDriver: Driver {
      let name: String
      
      init(name: String) {
          self.name = name
      }
      
      func driveToDestination(_ destination: String, with food: String) {
          print("\(name) is driving to \(destination) to deliver \(food).")
      }
  }

  // class LittleLemon { }

  // let littleLemon = LittleLemon() // this is an instance

  class LittleLemon {
      var deliveryDriver: Driver?
      
      func deliverFood(_ food: String, to destination: String) {
          if let deliveryDriver = deliveryDriver {
              deliveryDriver.driveToDestination(destination, with: food)
          } else {
              print("No delivery driver")
          }
      }
  }
 
 */


// MARK: Step 4: Test the Delegate Pattern
protocol Driver {
    var name: String { get }
    func driveToDestination(_ destination: String, with food: String)
}

class DeliveryDriver: Driver {
    let name: String
    
    init(name: String) {
        self.name = name
    }
    
    func driveToDestination(_ destination: String, with food: String) {
        print("\(name) is driving to \(destination) to deliver \(food).")
    }
}

class LittleLemon {
    var deliveryDriver: Driver?
    
    func deliverFood(_ food: String, to destination: String) {
        if let deliveryDriver = deliveryDriver {
            deliveryDriver.driveToDestination(destination, with: food)
        } else {
            print("No delivery driver")
        }
    }
}

// Create a driver
let bob = DeliveryDriver(name: "Bob")

// Create a restaurant instance
let littleLemon = LittleLemon()

// Attemp delivery before assigning driver
littleLemon.deliverFood("Super Spaghetti", to: "1 Spaghetti Lane")

// Assign the driver to the restaurant
littleLemon.deliveryDriver = bob

// Attemp delivery again
littleLemon.deliverFood("Super Spaghetti", to: "1 Spaghetti Lane")
